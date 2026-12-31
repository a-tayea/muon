-- Accounts, reserved usernames, devices, and key packages.
--
-- Usernames are stored lowercase, so a unique constraint also refuses the
-- same name in a different letter case. One partial unique index allows only
-- one active phone per account. Several phones may be waiting.
--
-- A time zone must be a name Postgres knows. Fixed offsets are not in that
-- list. The check is a trigger because pg_timezone_names is not immutable
-- and cannot be used in a check constraint.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.accounts (
  id uuid primary key,
  username text not null,
  username_changed_at timestamptz,
  display_name text not null,
  phone text,
  open_messaging boolean not null default false,
  time_zone text not null,
  last_seen_at timestamptz,
  identity_key bytea not null,
  new_phones_blocked_until timestamptz,
  status text not null,
  created_at timestamptz not null default now(),
  constraint accounts_username_key unique (username),
  constraint accounts_username_format check (username ~ '^[a-z0-9_]{3,24}$'),
  constraint accounts_display_name_length check (
    char_length(display_name) between 1 and 50
  ),
  constraint accounts_status_check check (
    status in ('active', 'suspended', 'deleting')
  )
);

comment on table private.accounts is
  'One row per signed-in person. id is the Supabase Auth user ID.';

create table private.reserved_usernames (
  username text primary key,
  reserved_until timestamptz,
  released_by uuid references private.accounts (id) on delete set null,
  constraint reserved_usernames_format check (username ~ '^[a-z0-9_]{3,24}$')
);

comment on table private.reserved_usernames is
  'Usernames that cannot be taken. Null reserved_until means forever.';

create index reserved_usernames_released_by_idx
  on private.reserved_usernames (released_by);

create table private.devices (
  id uuid primary key,
  account_id uuid not null references private.accounts (id) on delete cascade,
  platform text not null,
  push_token text,
  app_version text not null,
  state text not null,
  identity_key bytea not null,
  waiting_until timestamptz,
  created_at timestamptz not null default now(),
  last_active_at timestamptz not null default now(),
  constraint devices_platform_check check (platform = 'android'),
  constraint devices_state_check check (
    state in ('waiting', 'active', 'refused', 'signed_out')
  )
);

comment on table private.devices is
  'Phones signed in to an account. At most one row per account is active.';

create index devices_account_id_idx on private.devices (account_id);

create unique index devices_one_active_per_account
  on private.devices (account_id)
  where state = 'active';

create table private.key_packages (
  id bigint generated always as identity primary key,
  device_id uuid not null references private.devices (id) on delete cascade,
  package bytea not null,
  is_last_resort boolean not null default false,
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

comment on table private.key_packages is
  'Single-use public key bundles for starting a direct chat.';

create index key_packages_device_id_idx on private.key_packages (device_id);

create unique index key_packages_one_last_resort_per_device
  on private.key_packages (device_id)
  where is_last_resort;

create function private.accounts_time_zone_known()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if not exists (
    select 1
    from pg_catalog.pg_timezone_names
    where name = new.time_zone
  ) then
    raise exception 'time zone must be a name Postgres knows'
      using errcode = '23514';
  end if;
  return new;
end;
$$;

create trigger accounts_time_zone_known
before insert or update of time_zone on private.accounts
for each row
execute function private.accounts_time_zone_known();

alter table private.accounts enable row level security;
alter table private.reserved_usernames enable row level security;
alter table private.devices enable row level security;
alter table private.key_packages enable row level security;

revoke all on table private.accounts from public, anon, authenticated, service_role;
revoke all on table private.reserved_usernames from public, anon, authenticated, service_role;
revoke all on table private.devices from public, anon, authenticated, service_role;
revoke all on table private.key_packages from public, anon, authenticated, service_role;

revoke all on function private.accounts_time_zone_known()
  from public, anon, authenticated, service_role;
