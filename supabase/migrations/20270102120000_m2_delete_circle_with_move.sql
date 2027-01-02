-- M2-09 Delete a circle and move what it holds, in one step (P-2).
--
-- delete_circle gains p_move_to. With it, the circle's contacts and groups go
-- there before the circle is deleted, and the release position of each chat
-- that moves is cleared (database-server.md section 10.3). Without it, a circle
-- that holds a contact or a group is still refused as circle_in_use.
--
-- Rows of groups already left are kept, and still name a circle
-- (database-server.md section 6). They move with the rest, or to the main
-- circle when no target is given.
--
-- A target that is not the caller's, does not exist or is the circle itself is
-- refused as invalid_circle. unknown_circle means the circle to delete is gone,
-- which the app takes as done.

drop function public.delete_circle(uuid, uuid);
drop function private.delete_circle(uuid, uuid);

create function private.delete_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_move_to uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_is_main boolean;
  v_target uuid;
  v_direct_chats uuid[];
begin
  v_account := private.require_active_account(p_device_id);

  -- The direct chats of the contacts in this circle.
  select coalesce(pg_catalog.array_agg(d.id), '{}')
    into v_direct_chats
  from private.contacts ct
  join private.chats d
    on d.kind = 'direct'
    and d.direct_low = least(v_account.id, ct.contact_id)
    and d.direct_high = greatest(v_account.id, ct.contact_id)
  where ct.owner_id = v_account.id
    and ct.circle_id = p_circle_id;

  -- Lock order (database-server.md section 1): chats, then circle_modes in
  -- ascending circle ID, then everything else.
  perform 1
  from private.chats c
  where c.id = any (v_direct_chats)
    or c.id in (
      select m.chat_id
      from private.chat_members m
      where m.account_id = v_account.id
        and m.circle_id = p_circle_id
    )
  order by c.id
  for update;

  perform 1
  from private.circle_modes m
  where m.circle_id in (p_circle_id, p_move_to)
    and m.account_id = v_account.id
  order by m.circle_id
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

  if p_move_to is null then
    select c.id
      into v_target
    from private.circles c
    where c.account_id = v_account.id
      and c.is_main;
  else
    select c.id
      into v_target
    from private.circles c
    where c.id = p_move_to
      and c.account_id = v_account.id
      and c.id <> p_circle_id;

    if v_target is null then
      raise exception 'invalid_circle'
        using errcode = 'P0001';
    end if;

    update private.chat_members m
    set release_generation = null, release_epoch = null
    where m.account_id = v_account.id
      and m.chat_id = any (v_direct_chats);

    update private.contacts ct
    set circle_id = v_target
    where ct.owner_id = v_account.id
      and ct.circle_id = p_circle_id;
  end if;

  update private.chat_members m
  set
    circle_id = v_target,
    release_generation = null,
    release_epoch = null
  where m.account_id = v_account.id
    and m.circle_id = p_circle_id
    and (p_move_to is not null or m.left_at is not null);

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

comment on function private.delete_circle(uuid, uuid, uuid) is
  'Deletes a circle that is not main, after moving what it holds to p_move_to.';

create function public.delete_circle(
  p_device_id uuid,
  p_circle_id uuid,
  p_move_to uuid default null
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.delete_circle(p_device_id, p_circle_id, p_move_to);
$$;

comment on function public.delete_circle(uuid, uuid, uuid) is
  'Deletes a circle. Requires the active phone.';

revoke all on function private.delete_circle(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.delete_circle(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;
grant execute on function public.delete_circle(uuid, uuid, uuid)
  to authenticated;
