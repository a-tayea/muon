-- M2-12 The signed-in user's own profile: read it, edit it, and change the
-- username.
--
-- All three return the profile as the server now holds it, so a phone whose
-- earlier reply was lost catches up.
--
-- R-ACC-3 and P-3: a username changes once every 90 days, and the one given up
-- is reserved for 90 days, except for the person who gave it up.
--
-- A change says whether a name exists, so it asks through
-- username_is_unavailable, which charges the counter that no rollback undoes.

create function private.profile_of(p_account private.accounts)
returns jsonb
language sql
stable
set search_path = ''
as $$
  select pg_catalog.jsonb_build_object(
    'username', p_account.username,
    'username_changed_at', p_account.username_changed_at,
    'display_name', p_account.display_name,
    'phone', p_account.phone,
    'open_messaging', p_account.open_messaging
  );
$$;

create function private.my_profile(p_device_id uuid)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.profile_of(private.require_active_account(p_device_id));
$$;

comment on function private.my_profile(uuid) is
  'The caller''s own profile.';

create function private.update_profile(
  p_device_id uuid,
  p_display_name text,
  p_phone text,
  p_open_messaging boolean
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  if pg_catalog.char_length(p_display_name) not between 1 and 50 then
    raise exception 'invalid_display_name'
      using errcode = 'P0001';
  end if;

  if pg_catalog.char_length(p_phone) > 32 then
    raise exception 'invalid_phone'
      using errcode = 'P0001';
  end if;

  -- Null leaves a value as it is. An empty phone number removes it.
  update private.accounts a
  set
    display_name = coalesce(p_display_name, a.display_name),
    phone = case
      when p_phone is null then a.phone
      else nullif(p_phone, '')
    end,
    open_messaging = coalesce(p_open_messaging, a.open_messaging)
  where a.id = v_account.id
  returning a.* into v_account;

  return private.profile_of(v_account);
end;
$$;

comment on function private.update_profile(uuid, text, text, boolean) is
  'Changes the display name, phone number or open messaging. Null leaves a value.';

create function private.change_username(p_device_id uuid, p_username text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  c_wait constant interval := interval '90 days';
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  -- Two changes at once take turns, so the second sees the first.
  select a.*
    into v_account
  from private.accounts a
  where a.id = v_account.id
  for update;

  if not private.username_is_well_formed(p_username) then
    raise exception 'invalid_username'
      using errcode = 'P0001';
  end if;

  -- Also the answer to asking again after a lost reply.
  if p_username = v_account.username then
    return private.profile_of(v_account);
  end if;

  -- Before the name is looked up, so nothing is learnt while waiting.
  if v_account.username_changed_at + c_wait > pg_catalog.now() then
    raise exception 'username_change_too_soon'
      using errcode = 'P0001',
            detail = pg_catalog.to_char(
              (v_account.username_changed_at + c_wait) at time zone 'UTC',
              'YYYY-MM-DD"T"HH24:MI:SS"Z"'
            );
  end if;

  -- The same lock as account creation.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended(p_username, 1)
  );

  -- A name the caller gave up is theirs to take back.
  if private.username_is_unavailable(p_username)
     and (
       exists (
         select 1
         from private.accounts a
         where a.username = p_username
       )
       or not exists (
         select 1
         from private.reserved_usernames r
         where r.username = p_username
           and r.released_by = v_account.id
       )
     ) then
    raise exception 'username_taken'
      using errcode = 'P0001';
  end if;

  delete from private.reserved_usernames r
  where r.username = p_username;

  insert into private.reserved_usernames (username, reserved_until, released_by)
  values (v_account.username, pg_catalog.now() + c_wait, v_account.id)
  on conflict (username) do update
  set
    reserved_until = excluded.reserved_until,
    released_by = excluded.released_by;

  begin
    update private.accounts a
    set username = p_username, username_changed_at = pg_catalog.now()
    where a.id = v_account.id
    returning a.* into v_account;
  exception
    when unique_violation then
      raise exception 'username_taken'
        using errcode = 'P0001';
  end;

  return private.profile_of(v_account);
end;
$$;

comment on function private.change_username(uuid, text) is
  'Changes the username once every 90 days and reserves the old one for 90 days.';

create function public.my_profile(p_device_id uuid)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.my_profile(p_device_id);
$$;

create function public.update_profile(
  p_device_id uuid,
  p_display_name text default null,
  p_phone text default null,
  p_open_messaging boolean default null
)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.update_profile(
    p_device_id, p_display_name, p_phone, p_open_messaging
  );
$$;

create function public.change_username(p_device_id uuid, p_username text)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.change_username(p_device_id, p_username);
$$;

revoke all on function private.profile_of(private.accounts)
  from public, anon, authenticated, service_role;
revoke all on function private.my_profile(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.update_profile(uuid, text, text, boolean)
  from public, anon, authenticated, service_role;
revoke all on function private.change_username(uuid, text)
  from public, anon, authenticated, service_role;
revoke all on function public.my_profile(uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.update_profile(uuid, text, text, boolean)
  from public, anon, authenticated, service_role;
revoke all on function public.change_username(uuid, text)
  from public, anon, authenticated, service_role;

grant execute on function public.my_profile(uuid) to authenticated;
grant execute on function public.update_profile(uuid, text, text, boolean)
  to authenticated;
grant execute on function public.change_username(uuid, text) to authenticated;
