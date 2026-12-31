-- M2-01 Create an account.
--
-- Username checks and account creation happen after sign-in and before an
-- accounts row or an active phone exists. Those two calls require a signed-in
-- auth user. They do not use require_active_account, and that check is
-- unchanged for every other function.
--
-- rate_limits.account_id is the signed-in auth user ID. It matches the
-- account ID once the account exists, so a pre-account caller can be counted
-- without a placeholder account. The foreign key to accounts is dropped so
-- that insert can succeed. The column stays not null. The primary key and
-- checks stay as they were. The key is not retargeted at the auth schema.
--
-- Public wrappers are thin and run as definer only so they can call private.
-- Signed-in users have no USAGE on private. Each wrapper calls one private
-- function that uses an empty search path and checks the signed-in user
-- first. Execute is granted only to authenticated.

alter table private.rate_limits
  drop constraint rate_limits_account_id_fkey;

comment on column private.rate_limits.account_id is
  'Signed-in auth user ID. This is the same as the account ID once the account exists, so pre-account callers can be counted.';

comment on table private.rate_limits is
  'Per signed-in user counters. account_id is the auth user ID. target is empty when the limit is not per person.';

insert into private.reserved_usernames (username, reserved_until)
values
  ('muon', null),
  ('admin', null),
  ('support', null);

create function private.require_signed_in_user()
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
begin
  v_user := auth.uid();
  if v_user is null then
    raise exception 'not_signed_in'
      using errcode = 'P0001';
  end if;
  return v_user;
end;
$$;

comment on function private.require_signed_in_user() is
  'Returns the signed-in auth user ID. Used before an account or active phone exists.';

create function private.username_is_well_formed(p_username text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select p_username is not null
    and p_username ~ '^[a-z0-9_]{3,24}$';
$$;

comment on function private.username_is_well_formed(text) is
  'True when the username is already lowercase letters, digits or underscore, 3 to 24 characters.';

create function private.username_is_unavailable(p_username text)
returns boolean
language sql
stable
set search_path = ''
as $$
  select exists (
    select 1
    from private.accounts a
    where pg_catalog.lower(a.username) = pg_catalog.lower(p_username)
  )
  or exists (
    select 1
    from private.reserved_usernames r
    where pg_catalog.lower(r.username) = pg_catalog.lower(p_username)
      and (r.reserved_until is null or r.reserved_until > pg_catalog.now())
  );
$$;

comment on function private.username_is_unavailable(text) is
  'True when the username is taken, ignoring case, or reserved forever or until a future time.';

create function private.account_time_zone_is_allowed(p_time_zone text)
returns boolean
language sql
stable
set search_path = ''
as $$
  select p_time_zone is not null
    and p_time_zone !~ '^(Etc/)?GMT([+-][0-9]+|0)$'
    and p_time_zone not in (
      'EST', 'MST', 'HST', 'Factory', 'localtime', 'posixrules'
    )
    and p_time_zone !~ '^(posix|right)/'
    and exists (
      select 1
      from pg_catalog.pg_timezone_names
      where name = p_time_zone
    );
$$;

comment on function private.account_time_zone_is_allowed(text) is
  'True when the value is a named zone Postgres knows, not a fixed offset.';

create function private.check_username(p_username text)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
begin
  v_user := private.require_signed_in_user();

  perform private.enforce_rate_limit(
    v_user,
    'username_searches_per_hour',
    ''
  );

  if not private.username_is_well_formed(p_username) then
    return 'invalid';
  end if;

  if private.username_is_unavailable(p_username) then
    return 'taken';
  end if;

  return 'available';
end;
$$;

comment on function private.check_username(text) is
  'Returns available, taken or invalid for an exact username. Counts against username_searches_per_hour.';

create function private.create_account(
  p_username text,
  p_display_name text,
  p_time_zone text,
  p_identity_key bytea,
  p_device_id uuid,
  p_app_version text,
  p_phone text default null
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
  v_phone text;
  v_constraint text;
begin
  v_user := private.require_signed_in_user();

  if exists (
    select 1
    from private.accounts a
    where a.id = v_user
  ) then
    raise exception 'account_exists'
      using errcode = 'P0001';
  end if;

  if not private.username_is_well_formed(p_username) then
    raise exception 'invalid_username'
      using errcode = 'P0001';
  end if;

  if p_display_name is null
     or pg_catalog.char_length(p_display_name) < 1
     or pg_catalog.char_length(p_display_name) > 50 then
    raise exception 'invalid_display_name'
      using errcode = 'P0001';
  end if;

  if not private.account_time_zone_is_allowed(p_time_zone) then
    raise exception 'invalid_time_zone'
      using errcode = 'P0001';
  end if;

  if p_identity_key is null or pg_catalog.octet_length(p_identity_key) < 1 then
    raise exception 'invalid_identity_key'
      using errcode = 'P0001';
  end if;

  if p_device_id is null then
    raise exception 'invalid_device'
      using errcode = 'P0001';
  end if;

  if p_app_version is null or pg_catalog.char_length(p_app_version) < 1 then
    raise exception 'invalid_app_version'
      using errcode = 'P0001';
  end if;

  v_phone := p_phone;
  if v_phone is not null and v_phone = '' then
    v_phone := null;
  end if;

  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended(p_username, 1)
  );

  if private.username_is_unavailable(p_username) then
    raise exception 'username_taken'
      using errcode = 'P0001';
  end if;

  begin
    insert into private.accounts (
      id,
      username,
      display_name,
      phone,
      open_messaging,
      time_zone,
      identity_key,
      status
    ) values (
      v_user,
      p_username,
      p_display_name,
      v_phone,
      false,
      p_time_zone,
      p_identity_key,
      'active'
    );

    insert into private.devices (
      id,
      account_id,
      platform,
      app_version,
      state,
      identity_key
    ) values (
      p_device_id,
      v_user,
      'android',
      p_app_version,
      'active',
      p_identity_key
    );
  exception
    when unique_violation then
      get stacked diagnostics v_constraint = constraint_name;
      if v_constraint = 'accounts_username_key' then
        raise exception 'username_taken'
          using errcode = 'P0001';
      end if;
      raise;
  end;

  return v_user;
end;
$$;

comment on function private.create_account(text, text, text, bytea, uuid, text, text) is
  'Creates the signed-in user account and first active Android phone in one transaction.';

create function public.check_username(p_username text)
returns text
language sql
security definer
set search_path = ''
as $$
  select private.check_username(p_username);
$$;

comment on function public.check_username(text) is
  'Checks whether a username is available. Requires a signed-in user.';

create function public.create_account(
  p_username text,
  p_display_name text,
  p_time_zone text,
  p_identity_key bytea,
  p_device_id uuid,
  p_app_version text,
  p_phone text default null
)
returns uuid
language sql
security definer
set search_path = ''
as $$
  select private.create_account(
    p_username,
    p_display_name,
    p_time_zone,
    p_identity_key,
    p_device_id,
    p_app_version,
    p_phone
  );
$$;

comment on function public.create_account(text, text, text, bytea, uuid, text, text) is
  'Creates the signed-in user account and first active phone. Requires a signed-in user.';

revoke all on function private.require_signed_in_user()
  from public, anon, authenticated, service_role;
revoke all on function private.username_is_well_formed(text)
  from public, anon, authenticated, service_role;
revoke all on function private.username_is_unavailable(text)
  from public, anon, authenticated, service_role;
revoke all on function private.account_time_zone_is_allowed(text)
  from public, anon, authenticated, service_role;
revoke all on function private.check_username(text)
  from public, anon, authenticated, service_role;
revoke all on function private.create_account(text, text, text, bytea, uuid, text, text)
  from public, anon, authenticated, service_role;

revoke all on function public.check_username(text)
  from public, anon, authenticated, service_role;
revoke all on function public.create_account(text, text, text, bytea, uuid, text, text)
  from public, anon, authenticated, service_role;

grant execute on function public.check_username(text) to authenticated;
grant execute on function public.create_account(text, text, text, bytea, uuid, text, text)
  to authenticated;
