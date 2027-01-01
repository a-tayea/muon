-- M2-04 Keys for a new account.
--
-- A phone publishes single-use key packages and one last-resort package. Only
-- public parts reach the server. Claiming removes a single-use package. The
-- last resort stays, and is given when no single-use package is left.
--
-- A phone holds at most 20 single-use packages, which bounds what one account
-- can store. A stored package expires after 80 days. The package itself lasts
-- 84, so a claimed package is still usable for a few days. The status leaves
-- out a last resort with less than 7 days left, so the phone replaces it in
-- time.
--
-- A claim for someone who blocked the caller, who does not exist or who has no
-- active phone returns null, so the three cannot be told apart. Every claim
-- counts against the limits, whatever it returns.

create function private.publish_key_packages(
  p_device_id uuid,
  p_packages bytea[],
  p_last_resort bytea
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_count integer;
begin
  perform private.require_active_account(p_device_id);

  v_count := coalesce(pg_catalog.cardinality(p_packages), 0);

  if v_count > 20
     or (v_count = 0 and p_last_resort is null)
     or exists (
       select 1
       from pg_catalog.unnest(p_packages) as u (package)
       where u.package is null
          or pg_catalog.octet_length(u.package) not between 1 and 4096
     )
     or pg_catalog.octet_length(p_last_resort) not between 1 and 4096 then
    raise exception 'invalid_key_package'
      using errcode = 'P0001';
  end if;

  -- One publish at a time for a phone, so the cap and the single last resort
  -- hold when two calls arrive together.
  perform 1
  from private.devices d
  where d.id = p_device_id
  for update;

  delete from private.key_packages k
  where k.device_id = p_device_id
    and k.expires_at <= pg_catalog.now();

  if p_last_resort is not null then
    delete from private.key_packages k
    where k.device_id = p_device_id
      and k.is_last_resort;

    insert into private.key_packages (
      device_id,
      package,
      is_last_resort,
      expires_at
    ) values (
      p_device_id,
      p_last_resort,
      true,
      pg_catalog.now() + interval '80 days'
    );
  end if;

  insert into private.key_packages (device_id, package, expires_at)
  select p_device_id, u.package, pg_catalog.now() + interval '80 days'
  from pg_catalog.unnest(p_packages) with ordinality as u (package, position)
  order by u.position;

  delete from private.key_packages k
  where k.id in (
    select p.id
    from private.key_packages p
    where p.device_id = p_device_id
      and not p.is_last_resort
    order by p.id desc
    offset 20
  );
end;
$$;

comment on function private.publish_key_packages(uuid, bytea[], bytea) is
  'Stores the active phone''s public key packages, keeping the newest 20 single-use ones.';

create function private.key_package_status(p_device_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_status jsonb;
begin
  perform private.require_active_account(p_device_id);

  select pg_catalog.jsonb_build_object(
    'single_use',
    pg_catalog.count(*) filter (
      where not k.is_last_resort and k.expires_at > pg_catalog.now()
    ),
    'has_last_resort',
    coalesce(
      pg_catalog.bool_or(
        k.is_last_resort
        and k.expires_at > pg_catalog.now() + interval '7 days'
      ),
      false
    )
  )
  into v_status
  from private.key_packages k
  where k.device_id = p_device_id;

  return v_status;
end;
$$;

comment on function private.key_package_status(uuid) is
  'How many usable single-use packages the active phone has left, and whether its last resort is still good.';

create function private.claim_key_package(
  p_device_id uuid,
  p_account_id uuid
)
returns bytea
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_caller private.accounts;
  v_target_device uuid;
  v_package bytea;
begin
  v_caller := private.require_active_account(p_device_id);

  if p_account_id is null then
    raise exception 'invalid_account'
      using errcode = 'P0001';
  end if;

  perform private.enforce_rate_limit(
    v_caller.id,
    'key_package_claims_per_hour',
    ''
  );
  perform private.enforce_rate_limit(
    v_caller.id,
    'key_package_claims_per_person_per_day',
    p_account_id::text
  );

  select d.id
    into v_target_device
  from private.devices d
  join private.accounts a on a.id = d.account_id
  where d.account_id = p_account_id
    and d.account_id <> v_caller.id
    and d.state = 'active'
    and a.status = 'active'
    and not exists (
      select 1
      from private.blocks b
      where b.blocker_id = p_account_id
        and b.blocked_id = v_caller.id
    );

  if v_target_device is null then
    return null;
  end if;

  -- skip locked: two claims at the same moment never get the same package.
  delete from private.key_packages k
  where k.id = (
    select p.id
    from private.key_packages p
    where p.device_id = v_target_device
      and not p.is_last_resort
      and p.expires_at > pg_catalog.now()
    order by p.id
    limit 1
    for update skip locked
  )
  returning k.package into v_package;

  if v_package is null then
    select p.package
      into v_package
    from private.key_packages p
    where p.device_id = v_target_device
      and p.is_last_resort
      and p.expires_at > pg_catalog.now();
  end if;

  return v_package;
end;
$$;

comment on function private.claim_key_package(uuid, uuid) is
  'Gives one key package of another account''s active phone, removing it unless it is the last resort.';

create function public.publish_key_packages(
  p_device_id uuid,
  p_packages bytea[],
  p_last_resort bytea default null
)
returns void
language sql
security definer
set search_path = ''
as $$
  select private.publish_key_packages(p_device_id, p_packages, p_last_resort);
$$;

comment on function public.publish_key_packages(uuid, bytea[], bytea) is
  'Stores the active phone''s public key packages.';

create function public.key_package_status(p_device_id uuid)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.key_package_status(p_device_id);
$$;

comment on function public.key_package_status(uuid) is
  'How many key packages the active phone has left.';

create function public.claim_key_package(p_device_id uuid, p_account_id uuid)
returns bytea
language sql
security definer
set search_path = ''
as $$
  select private.claim_key_package(p_device_id, p_account_id);
$$;

comment on function public.claim_key_package(uuid, uuid) is
  'Claims one key package for starting a direct chat.';

revoke all on function private.publish_key_packages(uuid, bytea[], bytea)
  from public, anon, authenticated, service_role;
revoke all on function private.key_package_status(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.claim_key_package(uuid, uuid)
  from public, anon, authenticated, service_role;

revoke all on function public.publish_key_packages(uuid, bytea[], bytea)
  from public, anon, authenticated, service_role;
revoke all on function public.key_package_status(uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.claim_key_package(uuid, uuid)
  from public, anon, authenticated, service_role;

grant execute on function public.publish_key_packages(uuid, bytea[], bytea)
  to authenticated;
grant execute on function public.key_package_status(uuid) to authenticated;
grant execute on function public.claim_key_package(uuid, uuid)
  to authenticated;
