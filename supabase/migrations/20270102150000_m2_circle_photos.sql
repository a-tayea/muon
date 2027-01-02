-- M2-10 Circle photos.
--
-- Photos are kept in the private avatars bucket, under a random name that the
-- server issues. A new photo always gets a new name, so nothing is ever
-- overwritten: there is no update policy.
--
-- The app asks new_circle_photo for a name, uploads to Storage and then calls
-- set_circle_photo. Only an issued name can be uploaded to. Without that, trying
-- to upload to a path would answer "already exists" exactly when a photo is
-- there, and so tell someone who was blocked or removed what happened. The
-- policy is checked before the name is, so every other name is refused alike.
-- For the same reason a move finds nothing and a single delete is refused.
-- Bulk delete over the S3 protocol looks names up with superuser rights, which
-- nothing here can change: that protocol has to stay switched off.
--
-- Reading is
-- decided by the face rules (database-server.md section 10.9, R-FACE-1 to
-- R-FACE-4): knowing a path is not enough.
--
-- Someone who may see a photo can only download that exact path. Listing the
-- bucket shows nobody else's photos, so public photos cannot be collected.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('avatars', 'avatars', false, 500000, array['image/jpeg'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

-- One circle per photo.
create unique index circles_photo_path_key
  on private.circles (photo_path)
  where photo_path is not null;

-- Whether the signed-in user may see the photo at p_name as someone else.
create function private.can_read_avatar(p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from private.circles c
    join private.accounts o on o.id = c.account_id and o.status = 'active'
    join private.accounts v on v.id = auth.uid() and v.status = 'active'
    where c.photo_path = p_name
      and not exists (
        select 1
        from private.blocks b
        where b.blocker_id = o.id
          and b.blocked_id = v.id
      )
      -- Someone the owner added sees the face of the circle they are in.
      -- Anyone else sees the main circle's photo, if it is public.
      and case
        when exists (
          select 1
          from private.contacts ct
          where ct.owner_id = o.id
            and ct.contact_id = v.id
        ) then exists (
          select 1
          from private.contacts ct
          where ct.owner_id = o.id
            and ct.contact_id = v.id
            and ct.circle_id = c.id
        )
        else c.is_main and c.photo_public
      end
  );
$$;

-- Names issued for an upload that has not reached a circle. A name carries
-- nothing about its account, because viewers receive it.
create table private.avatar_uploads (
  name text primary key,
  account_id uuid not null references private.accounts (id) on delete cascade,
  created_at timestamptz not null default now()
);

comment on table private.avatar_uploads is
  'Photo names an account may upload to.';

create index avatar_uploads_account_id_idx
  on private.avatar_uploads (account_id);

alter table private.avatar_uploads enable row level security;

revoke all on table private.avatar_uploads
  from public, anon, authenticated, service_role;

-- Whether the signed-in user may upload a photo named p_name.
create function private.can_add_avatar(p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from private.avatar_uploads u
    join private.accounts a on a.id = u.account_id and a.status = 'active'
    where u.name = p_name
      and u.account_id = auth.uid()
  );
$$;

create function private.avatar_in_use(p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from private.circles c
    where c.photo_path = p_name
  );
$$;

-- Policies run as the signed-in user, so they may call these three. The schema
-- is not exposed, and that user has no usage on it, so the app cannot.
revoke all on function private.can_read_avatar(text)
  from public, anon, authenticated, service_role;
revoke all on function private.can_add_avatar(text)
  from public, anon, authenticated, service_role;
revoke all on function private.avatar_in_use(text)
  from public, anon, authenticated, service_role;
grant execute on function private.can_read_avatar(text) to authenticated;
grant execute on function private.can_add_avatar(text) to authenticated;
grant execute on function private.avatar_in_use(text) to authenticated;

-- Move is hidden even from the owner. Storage says "already exists" for a
-- move onto a photo before it checks permission, but only once it has read the
-- source. Any later bucket needs the same, or it offers a source to move from.
create policy avatars_read on storage.objects
for select to authenticated
using (
  bucket_id = 'avatars'
  and (
    (
      owner_id = (select auth.uid())::text
      and not storage.allow_only_operation('object.move')
    )
    or (
      storage.allow_only_operation('object.get_authenticated')
      and private.can_read_avatar(name)
    )
  )
);

create policy avatars_upload on storage.objects
for insert to authenticated
with check (bucket_id = 'avatars' and private.can_add_avatar(name));

create policy avatars_remove on storage.objects
for delete to authenticated
using (
  bucket_id = 'avatars'
  and owner_id = (select auth.uid())::text
  and not private.avatar_in_use(name)
);

-- The count keeps one account from filling the storage: unused photos are
-- removed around each change, so an account needs little more than one for
-- each circle.
create function private.new_circle_photo(p_device_id uuid)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_name text;
begin
  v_account := private.require_active_account(p_device_id);

  -- One at a time, so that two calls cannot both pass the limit.
  perform private.lock_account_circles(v_account.id);

  -- An upload does not take an hour. One that never happened is forgotten.
  delete from private.avatar_uploads u
  where u.account_id = v_account.id
    and u.created_at < pg_catalog.now() - interval '1 hour'
    and not exists (
      select 1
      from storage.objects s
      where s.bucket_id = 'avatars'
        and s.name = u.name
    );

  if (
    select pg_catalog.count(*)
    from (
      select s.name
      from storage.objects s
      where s.bucket_id = 'avatars'
        and s.owner_id = v_account.id::text
      union
      select u.name
      from private.avatar_uploads u
      where u.account_id = v_account.id
    ) as held
  ) >= 50 then
    raise exception 'too_many_photos'
      using errcode = 'P0001';
  end if;

  v_name := pg_catalog.gen_random_uuid()::text || '.jpg';

  insert into private.avatar_uploads (name, account_id)
  values (v_name, v_account.id);

  return v_name;
end;
$$;

comment on function private.new_circle_photo(uuid) is
  'A new photo name the caller may upload to.';

-- For one file, Storage looks the row up with superuser rights and answers
-- "access denied" if it is there and "not found" if it is not. This fires even
-- when no row matches, so both get the same refusal. The list form, which the
-- app uses, answers alike by itself.
create function private.refuse_single_delete()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if current_user = 'authenticated'
     and not storage.allow_only_operation('object.delete_many') then
    raise exception 'one file cannot be deleted on its own'
      using errcode = '42501';
  end if;
  return null;
end;
$$;

revoke all on function private.refuse_single_delete()
  from public, anon, authenticated, service_role;

create trigger objects_refuse_single_delete
before delete on storage.objects
for each statement execute function private.refuse_single_delete();

create function private.set_circle_photo(
  p_device_id uuid,
  p_circle_id uuid,
  p_photo_path text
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

  -- Only a photo the caller uploaded, and that no other circle shows.
  if not exists (
    select 1
    from storage.objects s
    where s.bucket_id = 'avatars'
      and s.name = p_photo_path
      and s.owner_id = v_account.id::text
  ) or exists (
    select 1
    from private.circles c
    where c.photo_path = p_photo_path
      and c.id is distinct from p_circle_id
  ) then
    raise exception 'invalid_photo'
      using errcode = 'P0001';
  end if;

  update private.circles c
  set photo_path = p_photo_path, updated_at = pg_catalog.now()
  where c.id = p_circle_id
    and c.account_id = v_account.id;

  if not found then
    raise exception 'unknown_circle'
      using errcode = 'P0001';
  end if;

  -- A name is used once.
  delete from private.avatar_uploads u
  where u.name = p_photo_path;
end;
$$;

comment on function private.set_circle_photo(uuid, uuid, text) is
  'Shows an uploaded photo on one of the caller''s circles.';

-- Storage refuses deletes made in SQL, so the phone removes the files.
create function private.unused_circle_photos(p_device_id uuid)
returns setof text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  -- What is listed is about to be removed, so its name is given up.
  delete from private.avatar_uploads u
  where u.account_id = v_account.id
    and exists (
      select 1
      from storage.objects s
      where s.bucket_id = 'avatars'
        and s.name = u.name
    );

  return query
  select s.name
  from storage.objects s
  where s.bucket_id = 'avatars'
    and s.owner_id = v_account.id::text
    and not exists (
      select 1
      from private.circles c
      where c.photo_path = s.name
    );
end;
$$;

comment on function private.unused_circle_photos(uuid) is
  'The caller''s uploaded photos that no circle shows.';

create function public.new_circle_photo(p_device_id uuid)
returns text
language sql
security definer
set search_path = ''
as $$
  select private.new_circle_photo(p_device_id);
$$;

comment on function public.new_circle_photo(uuid) is
  'Issues a photo name. Requires the active phone.';

create function public.set_circle_photo(
  p_device_id uuid,
  p_circle_id uuid,
  p_photo_path text
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.set_circle_photo(p_device_id, p_circle_id, p_photo_path);
$$;

comment on function public.set_circle_photo(uuid, uuid, text) is
  'Sets a circle photo. Requires the active phone.';

create function public.unused_circle_photos(p_device_id uuid)
returns setof text
language sql
security definer
set search_path = ''
as $$
  select private.unused_circle_photos(p_device_id);
$$;

comment on function public.unused_circle_photos(uuid) is
  'Lists photos to remove. Requires the active phone.';

revoke all on function private.set_circle_photo(uuid, uuid, text)
  from public, anon, authenticated, service_role;
revoke all on function private.unused_circle_photos(uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.set_circle_photo(uuid, uuid, text)
  from public, anon, authenticated, service_role;
revoke all on function public.unused_circle_photos(uuid)
  from public, anon, authenticated, service_role;
grant execute on function public.set_circle_photo(uuid, uuid, text)
  to authenticated;
grant execute on function public.unused_circle_photos(uuid) to authenticated;

revoke all on function private.new_circle_photo(uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.new_circle_photo(uuid)
  from public, anon, authenticated, service_role;
grant execute on function public.new_circle_photo(uuid) to authenticated;
