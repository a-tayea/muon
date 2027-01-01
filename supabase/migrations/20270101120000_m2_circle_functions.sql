-- M2-06 Circle functions.
--
-- The name, colour, icon, order and auto-download choices of a circle arrive
-- as private_data, encrypted on the phone. No function takes them any other
-- way. Reordering therefore saves new private_data for several circles at once.
--
-- The first circle of an account becomes its main circle, so an account with
-- circles always has one. set_main_circle moves the mark.
--
-- A circle that is not the caller's and one that does not exist are refused
-- alike, as unknown_circle.
--
-- photo_path is not set here. The photo functions arrive with M2-10.

-- The check for one main circle is deferred, so it runs at commit, after the
-- elevated function that changed the circles has returned. As the signed-in
-- role it may not read private tables, so it has to be elevated itself. Its
-- search path is already empty and execute is already revoked.
alter function private.circles_require_one_main() security definer;

-- Serialises the changes to one account's circles that touch several rows or
-- depend on which circle is main. It is an advisory lock, so it does not get in
-- the way of the lock order in database-server.md section 1.
create function private.lock_account_circles(p_account_id uuid)
returns void
language sql
set search_path = ''
as $$
  select pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended(p_account_id::text, 2)
  );
$$;

comment on function private.lock_account_circles(uuid) is
  'Held until the transaction ends.';

create function private.circle_data_is_valid(p_private_data bytea)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select p_private_data is not null
    and pg_catalog.octet_length(p_private_data) between 1 and 4096;
$$;

create function private.create_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_private_data bytea,
  p_bio text,
  p_photo_public boolean,
  p_show_phone boolean,
  p_show_last_seen boolean,
  p_show_typing boolean,
  p_show_read_receipts boolean,
  p_show_hold_until boolean,
  p_allow_voice boolean,
  p_allow_image boolean,
  p_allow_file boolean
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_owner uuid;
begin
  v_account := private.require_active_account(p_device_id);

  if p_circle_id is null
     or not private.circle_data_is_valid(p_private_data)
     or pg_catalog.char_length(p_bio) > 200
     or pg_catalog.num_nulls(
       p_photo_public, p_show_phone, p_show_last_seen, p_show_typing,
       p_show_read_receipts, p_show_hold_until, p_allow_voice, p_allow_image,
       p_allow_file
     ) > 0 then
    raise exception 'invalid_circle'
      using errcode = 'P0001';
  end if;

  perform private.lock_account_circles(v_account.id);

  select c.account_id
    into v_owner
  from private.circles c
  where c.id = p_circle_id;

  -- A retry after a lost reply finds the circle already there.
  if v_owner = v_account.id then
    return;
  end if;

  if v_owner is not null then
    raise exception 'invalid_circle'
      using errcode = 'P0001';
  end if;

  insert into private.circles (
    id,
    account_id,
    is_main,
    private_data,
    bio,
    photo_public,
    show_phone,
    show_last_seen,
    show_typing,
    show_read_receipts,
    show_hold_until,
    allow_voice,
    allow_image,
    allow_file
  ) values (
    p_circle_id,
    v_account.id,
    not exists (
      select 1
      from private.circles c
      where c.account_id = v_account.id
    ),
    p_private_data,
    nullif(p_bio, ''),
    p_photo_public,
    p_show_phone,
    p_show_last_seen,
    p_show_typing,
    p_show_read_receipts,
    p_show_hold_until,
    p_allow_voice,
    p_allow_image,
    p_allow_file
  );
end;
$$;

comment on function private.create_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) is
  'Creates a circle for the active phone''s account. The first one is the main circle.';

create function private.update_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_private_data bytea,
  p_bio text,
  p_photo_public boolean,
  p_show_phone boolean,
  p_show_last_seen boolean,
  p_show_typing boolean,
  p_show_read_receipts boolean,
  p_show_hold_until boolean,
  p_allow_voice boolean,
  p_allow_image boolean,
  p_allow_file boolean
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  if not private.circle_data_is_valid(p_private_data)
     or pg_catalog.char_length(p_bio) > 200
     or pg_catalog.num_nulls(
       p_photo_public, p_show_phone, p_show_last_seen, p_show_typing,
       p_show_read_receipts, p_show_hold_until, p_allow_voice, p_allow_image,
       p_allow_file
     ) > 0 then
    raise exception 'invalid_circle'
      using errcode = 'P0001';
  end if;

  update private.circles c
  set
    private_data = p_private_data,
    bio = nullif(p_bio, ''),
    photo_public = p_photo_public,
    show_phone = p_show_phone,
    show_last_seen = p_show_last_seen,
    show_typing = p_show_typing,
    show_read_receipts = p_show_read_receipts,
    show_hold_until = p_show_hold_until,
    allow_voice = p_allow_voice,
    allow_image = p_allow_image,
    allow_file = p_allow_file,
    updated_at = pg_catalog.now()
  where c.id = p_circle_id
    and c.account_id = v_account.id;

  if not found then
    raise exception 'unknown_circle'
      using errcode = 'P0001';
  end if;
end;
$$;

comment on function private.update_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) is
  'Replaces everything the owner can edit on one circle.';

create function private.reorder_circles(
  p_device_id uuid,
  p_circle_ids uuid[],
  p_private_data bytea[]
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_count integer;
  v_updated integer;
begin
  v_account := private.require_active_account(p_device_id);

  v_count := coalesce(pg_catalog.cardinality(p_circle_ids), 0);

  if v_count = 0
     or v_count is distinct from pg_catalog.cardinality(p_private_data)
     or (
       select pg_catalog.count(distinct u.circle_id)
       from pg_catalog.unnest(p_circle_ids) as u (circle_id)
     ) <> v_count
     or exists (
       select 1
       from pg_catalog.unnest(p_private_data) as u (private_data)
       where not private.circle_data_is_valid(u.private_data)
     ) then
    raise exception 'invalid_circle'
      using errcode = 'P0001';
  end if;

  perform private.lock_account_circles(v_account.id);

  update private.circles c
  set
    private_data = u.private_data,
    updated_at = pg_catalog.now()
  from rows from (
    pg_catalog.unnest(p_circle_ids),
    pg_catalog.unnest(p_private_data)
  ) as u (circle_id, private_data)
  where c.id = u.circle_id
    and c.account_id = v_account.id;

  get diagnostics v_updated = row_count;

  if v_updated <> v_count then
    raise exception 'unknown_circle'
      using errcode = 'P0001';
  end if;
end;
$$;

comment on function private.reorder_circles(uuid, uuid[], bytea[]) is
  'Saves new private_data, which holds the order, for several circles. All or none.';

create function private.delete_circle(
  p_device_id uuid,
  p_circle_id uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_is_main boolean;
begin
  v_account := private.require_active_account(p_device_id);

  -- circle_modes comes first in the lock order, and deleting the circle writes
  -- to its row.
  perform 1
  from private.circle_modes m
  where m.circle_id = p_circle_id
    and m.account_id = v_account.id
  for update;

  perform private.lock_account_circles(v_account.id);

  select c.is_main
    into v_is_main
  from private.circles c
  where c.id = p_circle_id
    and c.account_id = v_account.id;

  if v_is_main is null then
    raise exception 'unknown_circle'
      using errcode = 'P0001';
  end if;

  if v_is_main then
    raise exception 'circle_is_main'
      using errcode = 'P0001';
  end if;

  -- The foreign keys of contacts and chat_members refuse the delete.
  begin
    delete from private.circles c
    where c.id = p_circle_id
      and c.account_id = v_account.id;
  exception
    when foreign_key_violation or restrict_violation then
      raise exception 'circle_in_use'
        using errcode = 'P0001';
  end;
end;
$$;

comment on function private.delete_circle(uuid, uuid) is
  'Deletes a circle that is not main and holds no contact or group.';

create function private.set_main_circle(
  p_device_id uuid,
  p_circle_id uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  perform private.lock_account_circles(v_account.id);

  if not exists (
    select 1
    from private.circles c
    where c.id = p_circle_id
      and c.account_id = v_account.id
  ) then
    raise exception 'unknown_circle'
      using errcode = 'P0001';
  end if;

  -- The old mark comes off first: there can never be two.
  update private.circles c
  set is_main = false, updated_at = pg_catalog.now()
  where c.account_id = v_account.id
    and c.is_main
    and c.id <> p_circle_id;

  update private.circles c
  set is_main = true, updated_at = pg_catalog.now()
  where c.id = p_circle_id
    and not c.is_main;
end;
$$;

comment on function private.set_main_circle(uuid, uuid) is
  'Makes one of the caller''s circles the main circle.';

create function public.create_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_private_data bytea,
  p_bio text,
  p_photo_public boolean,
  p_show_phone boolean,
  p_show_last_seen boolean,
  p_show_typing boolean,
  p_show_read_receipts boolean,
  p_show_hold_until boolean,
  p_allow_voice boolean,
  p_allow_image boolean,
  p_allow_file boolean
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.create_circle(
    p_device_id, p_circle_id, p_private_data, p_bio, p_photo_public,
    p_show_phone, p_show_last_seen, p_show_typing, p_show_read_receipts,
    p_show_hold_until, p_allow_voice, p_allow_image, p_allow_file
  );
$$;

comment on function public.create_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) is
  'Creates a circle. Requires the active phone.';

create function public.update_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_private_data bytea,
  p_bio text,
  p_photo_public boolean,
  p_show_phone boolean,
  p_show_last_seen boolean,
  p_show_typing boolean,
  p_show_read_receipts boolean,
  p_show_hold_until boolean,
  p_allow_voice boolean,
  p_allow_image boolean,
  p_allow_file boolean
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.update_circle(
    p_device_id, p_circle_id, p_private_data, p_bio, p_photo_public,
    p_show_phone, p_show_last_seen, p_show_typing, p_show_read_receipts,
    p_show_hold_until, p_allow_voice, p_allow_image, p_allow_file
  );
$$;

comment on function public.update_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) is
  'Edits a circle. Requires the active phone.';

create function public.reorder_circles(
  p_device_id uuid,
  p_circle_ids uuid[],
  p_private_data bytea[]
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.reorder_circles(p_device_id, p_circle_ids, p_private_data);
$$;

comment on function public.reorder_circles(uuid, uuid[], bytea[]) is
  'Reorders circles. Requires the active phone.';

create function public.delete_circle(
  p_device_id uuid,
  p_circle_id uuid
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.delete_circle(p_device_id, p_circle_id);
$$;

comment on function public.delete_circle(uuid, uuid) is
  'Deletes a circle. Requires the active phone.';

create function public.set_main_circle(
  p_device_id uuid,
  p_circle_id uuid
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.set_main_circle(p_device_id, p_circle_id);
$$;

comment on function public.set_main_circle(uuid, uuid) is
  'Chooses the main circle. Requires the active phone.';

revoke all on function private.lock_account_circles(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.circle_data_is_valid(bytea)
  from public, anon, authenticated, service_role;
revoke all on function private.create_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) from public, anon, authenticated, service_role;
revoke all on function private.update_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) from public, anon, authenticated, service_role;
revoke all on function private.reorder_circles(uuid, uuid[], bytea[])
  from public, anon, authenticated, service_role;
revoke all on function private.delete_circle(uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.set_main_circle(uuid, uuid)
  from public, anon, authenticated, service_role;

revoke all on function public.create_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) from public, anon, authenticated, service_role;
revoke all on function public.update_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) from public, anon, authenticated, service_role;
revoke all on function public.reorder_circles(uuid, uuid[], bytea[])
  from public, anon, authenticated, service_role;
revoke all on function public.delete_circle(uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.set_main_circle(uuid, uuid)
  from public, anon, authenticated, service_role;

grant execute on function public.create_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) to authenticated;
grant execute on function public.update_circle(
  uuid, uuid, bytea, text, boolean, boolean, boolean, boolean, boolean,
  boolean, boolean, boolean, boolean
) to authenticated;
grant execute on function public.reorder_circles(uuid, uuid[], bytea[])
  to authenticated;
grant execute on function public.delete_circle(uuid, uuid) to authenticated;
grant execute on function public.set_main_circle(uuid, uuid) to authenticated;
