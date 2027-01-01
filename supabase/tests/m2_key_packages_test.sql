begin;

\ir harness.psql

select plan(54);

create function tests.sign_in(p_user uuid)
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', p_user::text, true);
  perform set_config('request.jwt.claim.role', 'authenticated', true);
  perform set_config(
    'request.jwt.claims',
    json_build_object(
      'sub', p_user::text,
      'role', 'authenticated',
      'aud', 'authenticated'
    )::text,
    true
  );
end;
$$;

create function tests.sign_out()
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', '', true);
  perform set_config('request.jwt.claim.role', '', true);
  perform set_config('request.jwt.claims', '', true);
end;
$$;

-- p_count distinct packages, numbered from p_from.
create function tests.packages(p_from integer, p_count integer)
returns bytea[]
language sql
set search_path = ''
as $$
  select coalesce(
    array_agg(decode(lpad(to_hex(i), 4, '0'), 'hex') order by i),
    '{}'::bytea[]
  )
  from generate_series(p_from, p_from + p_count - 1) as i;
$$;

create function tests.single_use_count(p_device uuid)
returns bigint
language sql
set search_path = ''
as $$
  select count(*)
  from private.key_packages
  where device_id = p_device and not is_last_resort;
$$;

do $$
declare
  i integer;
begin
  -- a1 owns the packages. a2 and a3 claim. a4 is blocked by a1. a5 is
  -- suspended. a6 has no active phone.
  for i in 1..6 loop
    perform tests.create_signed_in_user(
      ('00000000-0000-4000-8000-00000000e00' || i)::uuid,
      'keys' || i || '@example.com'
    );
  end loop;
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
)
select
  ('00000000-0000-4000-8000-00000000e00' || i)::uuid,
  'keys_user_' || i,
  'Keys User',
  'Africa/Cairo',
  '\x01',
  case when i = 5 then 'suspended' else 'active' end
from generate_series(1, 6) as i;

-- f1 to f5 are the active phones of e001 to e005. f7 is a1's waiting phone
-- and f6 is a6's signed-out phone.
insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
)
select
  ('00000000-0000-4000-8000-00000000f00' || i)::uuid,
  ('00000000-0000-4000-8000-00000000e00' || i)::uuid,
  'android',
  '1.0.0',
  'active',
  '\x01'
from generate_series(1, 5) as i;

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
) values
  (
    '00000000-0000-4000-8000-00000000f007',
    '00000000-0000-4000-8000-00000000e001',
    'android', '1.0.0', 'waiting', '\x02'
  ),
  (
    '00000000-0000-4000-8000-00000000f006',
    '00000000-0000-4000-8000-00000000e006',
    'android', '1.0.0', 'signed_out', '\x02'
  );

insert into private.blocks (id, blocker_id, blocked_id, shown_name)
values (
  '00000000-0000-4000-8000-00000000bb01',
  '00000000-0000-4000-8000-00000000e001',
  '00000000-0000-4000-8000-00000000e004',
  'Keys User'
);

select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname in (
        'publish_key_packages', 'key_package_status', 'claim_key_package'
      )
      and p.prosecdef
      and p.proconfig @> array['search_path=""']
  ),
  3::bigint,
  'the private key package functions are elevated with an empty search path'
);

-- Who may call.

select tests.sign_out();

select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', tests.packages(1, 1))$$,
  'P0001', 'not_signed_in',
  'publishing with no sign-in is refused'
);
select throws_ok(
  $$select public.key_package_status('00000000-0000-4000-8000-00000000f001')$$,
  'P0001', 'not_signed_in',
  'asking for the status with no sign-in is refused'
);
select throws_ok(
  $$select public.claim_key_package(
      '00000000-0000-4000-8000-00000000f002',
      '00000000-0000-4000-8000-00000000e001')$$,
  'P0001', 'not_signed_in',
  'claiming with no sign-in is refused'
);

select tests.sign_in('00000000-0000-4000-8000-00000000e001');

select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f007', tests.packages(1, 1))$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot publish'
);
select throws_ok(
  $$select public.key_package_status('00000000-0000-4000-8000-00000000f007')$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot ask for the status'
);
select throws_ok(
  $$select public.claim_key_package(
      '00000000-0000-4000-8000-00000000f007',
      '00000000-0000-4000-8000-00000000e002')$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot claim'
);
select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f002', tests.packages(1, 1))$$,
  'P0001', 'device_not_active',
  'another user''s phone cannot be published for'
);
select throws_ok(
  $$select public.key_package_status('00000000-0000-4000-8000-00000000f002')$$,
  'P0001', 'device_not_active',
  'another user''s status cannot be read'
);

-- Publishing.

select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', '{}'::bytea[])$$,
  'P0001', 'invalid_key_package',
  'publishing nothing is refused'
);
select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', array[null]::bytea[])$$,
  'P0001', 'invalid_key_package',
  'a null package is refused'
);
select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', array['\x'::bytea])$$,
  'P0001', 'invalid_key_package',
  'an empty package is refused'
);
select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001',
      array[decode(repeat('00', 4097), 'hex')])$$,
  'P0001', 'invalid_key_package',
  'an oversized package is refused'
);
select throws_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', tests.packages(1, 21))$$,
  'P0001', 'invalid_key_package',
  'more than 20 packages in one call are refused'
);

select lives_ok(
  $$select public.publish_key_packages(
      '00000000-0000-4000-8000-00000000f001', tests.packages(1, 20), '\xaa01')$$,
  'an active phone publishes 20 packages and a last resort'
);
select is(
  tests.single_use_count('00000000-0000-4000-8000-00000000f001'),
  20::bigint,
  '20 single-use packages are stored'
);
select is(
  public.key_package_status('00000000-0000-4000-8000-00000000f001'),
  '{"single_use": 20, "has_last_resort": true}'::jsonb,
  'the status counts single-use packages apart from the last resort'
);
select ok(
  (
    select bool_and(
      expires_at > now() + interval '79 days'
      and expires_at <= now() + interval '84 days'
    )
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-00000000f001'
  ),
  'stored packages expire before their own 84-day lifetime ends'
);

select public.publish_key_packages(
  '00000000-0000-4000-8000-00000000f001', tests.packages(21, 2));

select is(
  tests.single_use_count('00000000-0000-4000-8000-00000000f001'),
  20::bigint,
  'a phone never holds more than 20 single-use packages'
);
select is(
  (
    select count(*)::bigint
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-00000000f001'
      and package in ('\x0001', '\x0002')
  ),
  0::bigint,
  'the oldest packages make room'
);

select public.publish_key_packages(
  '00000000-0000-4000-8000-00000000f001', '{}'::bytea[], '\xaa02');

select is(
  (
    select string_agg(encode(package, 'hex'), ',')
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-00000000f001' and is_last_resort
  ),
  'aa02',
  'a new last resort replaces the old one'
);

update private.key_packages
set expires_at = now() - interval '1 minute'
where package = '\x0003';

update private.key_packages
set expires_at = now() + interval '6 days'
where device_id = '00000000-0000-4000-8000-00000000f001' and is_last_resort;

select is(
  public.key_package_status('00000000-0000-4000-8000-00000000f001'),
  '{"single_use": 19, "has_last_resort": false}'::jsonb,
  'expired packages are not counted, and a last resort near its end is asked for again'
);

-- Claiming.

select tests.sign_in('00000000-0000-4000-8000-00000000e002');

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f002',
    '00000000-0000-4000-8000-00000000e001'
  ),
  '\x0004'::bytea,
  'a claim takes the oldest package that has not expired'
);
select is(
  (select count(*)::bigint from private.key_packages where package = '\x0004'),
  0::bigint,
  'a claimed package is removed'
);
select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f002',
    '00000000-0000-4000-8000-00000000e001'
  ),
  '\x0005'::bytea,
  'the next claim takes a different package'
);

select public.claim_key_package(
  '00000000-0000-4000-8000-00000000f002',
  '00000000-0000-4000-8000-00000000e001');

select throws_ok(
  $$select public.claim_key_package(
      '00000000-0000-4000-8000-00000000f002',
      '00000000-0000-4000-8000-00000000e001')$$,
  'P0001', 'rate_limited',
  'a fourth claim for the same person in a day is refused'
);
select is(
  tests.single_use_count('00000000-0000-4000-8000-00000000f001'),
  17::bigint,
  'a refused claim removes nothing'
);

select throws_ok(
  $$select public.claim_key_package(
      '00000000-0000-4000-8000-00000000f002', null)$$,
  'P0001', 'invalid_account',
  'a claim that names nobody is refused'
);
select is(
  (
    select count(*)::bigint
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-00000000e002'
      and target = ''
      and action = 'key_package_claims_per_person_per_day'
  ),
  0::bigint,
  'and uses no shared per-person counter'
);

select tests.sign_in('00000000-0000-4000-8000-00000000e003');

insert into private.rate_limits (account_id, action, target, window_start, count)
values (
  '00000000-0000-4000-8000-00000000e003',
  'key_package_claims_per_hour',
  '',
  date_trunc('hour', now() at time zone 'UTC') at time zone 'UTC',
  30
);

select throws_ok(
  $$select public.claim_key_package(
      '00000000-0000-4000-8000-00000000f003',
      '00000000-0000-4000-8000-00000000e001')$$,
  'P0001', 'rate_limited',
  'a 31st claim in an hour is refused'
);

delete from private.rate_limits
where account_id = '00000000-0000-4000-8000-00000000e003';

select tests.sign_in('00000000-0000-4000-8000-00000000e004');

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f004',
    '00000000-0000-4000-8000-00000000e001'
  ),
  null,
  'a blocked person is given nothing'
);
select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f004',
    '00000000-0000-4000-8000-00000000eeee'
  ),
  null,
  'an account that does not exist answers the same way'
);
select is(
  tests.single_use_count('00000000-0000-4000-8000-00000000f001'),
  17::bigint,
  'a blocked claim removes nothing'
);
select is(
  (
    select count(*)::bigint
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-00000000e004'
      and action = 'key_package_claims_per_hour'
      and count = 2
  ),
  1::bigint,
  'a claim that gives nothing still counts'
);

select tests.sign_in('00000000-0000-4000-8000-00000000e001');

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f001',
    '00000000-0000-4000-8000-00000000e001'
  ),
  null,
  'a phone cannot claim its own packages'
);

insert into private.key_packages (device_id, package, expires_at)
values
  ('00000000-0000-4000-8000-00000000f005', '\xbb05', now() + interval '1 day'),
  ('00000000-0000-4000-8000-00000000f006', '\xbb06', now() + interval '1 day'),
  ('00000000-0000-4000-8000-00000000f007', '\xbb07', now() + interval '1 day');

select tests.sign_in('00000000-0000-4000-8000-00000000e003');

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f003',
    '00000000-0000-4000-8000-00000000e005'
  ),
  null,
  'a suspended account gives nothing'
);
select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f003',
    '00000000-0000-4000-8000-00000000e006'
  ),
  null,
  'a signed-out phone''s packages are not given'
);

-- Only the packages of the active phone, never a waiting one.
delete from private.key_packages
where device_id = '00000000-0000-4000-8000-00000000f001'
  and not is_last_resort;

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f003',
    '00000000-0000-4000-8000-00000000e001'
  ),
  '\xaa02'::bytea,
  'with no single-use package left, the last resort is given'
);
select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f003',
    '00000000-0000-4000-8000-00000000e001'
  ),
  '\xaa02'::bytea,
  'the last resort is given again'
);
select is(
  (
    select count(*)::bigint
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-00000000f001' and is_last_resort
  ),
  1::bigint,
  'claiming never removes the last resort'
);

update private.key_packages
set expires_at = now() - interval '1 minute'
where device_id = '00000000-0000-4000-8000-00000000f001';

select tests.sign_in('00000000-0000-4000-8000-00000000e002');

delete from private.rate_limits
where account_id = '00000000-0000-4000-8000-00000000e002';

select is(
  public.claim_key_package(
    '00000000-0000-4000-8000-00000000f002',
    '00000000-0000-4000-8000-00000000e001'
  ),
  null,
  'an expired last resort is not given'
);

select tests.sign_in('00000000-0000-4000-8000-00000000e001');

select public.publish_key_packages(
  '00000000-0000-4000-8000-00000000f001', tests.packages(50, 1));

select is(
  (
    select count(*)::bigint
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-00000000f001'
  ),
  1::bigint,
  'publishing clears the phone''s expired packages'
);

-- Grants.

select ok(
  has_function_privilege(
    'authenticated',
    'public.publish_key_packages(uuid, bytea[], bytea)', 'EXECUTE'),
  'a signed-in user can publish'
);
select ok(
  has_function_privilege(
    'authenticated', 'public.key_package_status(uuid)', 'EXECUTE'),
  'a signed-in user can ask for the status'
);
select ok(
  has_function_privilege(
    'authenticated', 'public.claim_key_package(uuid, uuid)', 'EXECUTE'),
  'a signed-in user can claim'
);
select ok(
  not has_function_privilege(
    'anon', 'public.publish_key_packages(uuid, bytea[], bytea)', 'EXECUTE'),
  'anon cannot publish'
);
select ok(
  not has_function_privilege(
    'anon', 'public.key_package_status(uuid)', 'EXECUTE'),
  'anon cannot ask for the status'
);
select ok(
  not has_function_privilege(
    'anon', 'public.claim_key_package(uuid, uuid)', 'EXECUTE'),
  'anon cannot claim'
);
select ok(
  not has_function_privilege(
    'service_role',
    'public.publish_key_packages(uuid, bytea[], bytea)', 'EXECUTE'),
  'the secret role cannot publish'
);
select ok(
  not has_function_privilege(
    'service_role', 'public.key_package_status(uuid)', 'EXECUTE'),
  'the secret role cannot ask for the status'
);
select ok(
  not has_function_privilege(
    'service_role', 'public.claim_key_package(uuid, uuid)', 'EXECUTE'),
  'the secret role cannot claim'
);
select ok(
  not has_function_privilege(
    'authenticated',
    'private.publish_key_packages(uuid, bytea[], bytea)', 'EXECUTE'),
  'a signed-in user cannot execute the private publish'
);
select ok(
  not has_function_privilege(
    'authenticated', 'private.key_package_status(uuid)', 'EXECUTE'),
  'a signed-in user cannot execute the private status'
);
select ok(
  not has_function_privilege(
    'authenticated', 'private.claim_key_package(uuid, uuid)', 'EXECUTE'),
  'a signed-in user cannot execute the private claim'
);

select * from finish();
rollback;
