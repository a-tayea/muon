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

create function tests.username_search_retry_at()
returns text
language plpgsql
set search_path = ''
as $$
declare
  detail text;
begin
  begin
    perform public.check_username('retry_name');
  exception
    when sqlstate 'P0001' then
      get stacked diagnostics detail = pg_exception_detail;
      return detail;
  end;
  return null;
end;
$$;

select is(
  (
    select count(*)::bigint
    from private.reserved_usernames
    where username in ('muon', 'admin', 'support')
      and reserved_until is null
  ),
  3::bigint,
  'muon, admin and support are reserved forever'
);

select ok(
  not exists (
    select 1
    from pg_constraint
    where conname = 'rate_limits_account_id_fkey'
  ),
  'rate_limits.account_id no longer references accounts'
);

select col_not_null(
  'private',
  'rate_limits',
  'account_id',
  'rate_limits.account_id stays not null'
);

select ok(
  (
    select p.prosecdef
      and p.proconfig @> array['search_path=""']
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname = 'check_username'
  ),
  'the private username check is elevated and uses an empty search path'
);

select ok(
  (
    select p.prosecdef
      and p.proconfig @> array['search_path=""']
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname = 'create_account'
  ),
  'the private account creation is elevated and uses an empty search path'
);

select ok(
  (
    select p.prosecdef
      and p.proconfig @> array['search_path=""']
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname = 'require_active_account'
  ),
  'the active-account check is unchanged'
);

do $$
begin
  perform tests.create_signed_in_user(
    '00000000-0000-4000-8000-00000000a001',
    'preaccount@example.com'
  );
  perform tests.create_signed_in_user(
    '00000000-0000-4000-8000-00000000a002',
    'owner@example.com'
  );
  perform tests.create_signed_in_user(
    '00000000-0000-4000-8000-00000000a003',
    'second@example.com'
  );
  perform tests.create_signed_in_user(
    '00000000-0000-4000-8000-00000000a004',
    'atomic@example.com'
  );
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values (
  '00000000-0000-4000-8000-00000000a002',
  'takenname',
  'Taken Name',
  'Africa/Cairo',
  '\x01',
  'active'
);

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
) values (
  '00000000-0000-4000-8000-00000000d002',
  '00000000-0000-4000-8000-00000000a002',
  'android',
  '1.0.0',
  'active',
  '\x01'
);

insert into private.reserved_usernames (username, reserved_until)
values
  ('held_now', now() + interval '10 days'),
  ('held_old', now() - interval '1 day');

select tests.sign_out();

select throws_ok(
  $$select public.check_username('fresh_name')$$,
  'P0001',
  'not_signed_in',
  'a username check with no sign-in is refused'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'not_signed_in',
  'account creation with no sign-in is refused'
);

select tests.sign_in('00000000-0000-4000-8000-00000000a001');

select is(public.check_username(''), 'invalid', 'an empty username is invalid');
select is(public.check_username('ab'), 'invalid', 'a username shorter than 3 is invalid');
select is(
  public.check_username('abcdefghijklmnopqrstuvwxy'),
  'invalid',
  'a username longer than 24 is invalid'
);
select is(
  public.check_username('bad-name'),
  'invalid',
  'a username with a bad character is invalid'
);
select is(
  public.check_username('BadName'),
  'invalid',
  'a username with upper case is invalid'
);

select is(
  public.check_username('takenname'),
  'taken',
  'a taken username is unavailable'
);
select is(
  public.check_username('muon'),
  'taken',
  'a reserved-forever username is unavailable'
);
select is(
  public.check_username('held_now'),
  'taken',
  'a currently reserved username is unavailable'
);
select is(
  public.check_username('held_old'),
  'available',
  'an expired reservation no longer blocks the username'
);
select is(
  public.check_username('fresh_name'),
  'available',
  'an unused well-formed username is available'
);

select throws_ok(
  $$select public.create_account(
      'BadName',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'invalid_username',
  'account creation refuses a username with upper case'
);

select throws_ok(
  $$select public.create_account(
      'takenname',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'username_taken',
  'account creation refuses a taken username'
);

select throws_ok(
  $$select public.create_account(
      'admin',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'username_taken',
  'account creation refuses a reserved-forever username'
);

select throws_ok(
  $$select public.create_account(
      'held_now',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'username_taken',
  'account creation refuses a currently reserved username'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      '',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'invalid_display_name',
  'an empty display name is refused'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      '123456789012345678901234567890123456789012345678901',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'invalid_display_name',
  'a display name longer than 50 is refused'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      'Fresh Name',
      '+02:00',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'invalid_time_zone',
  'a fixed-offset time zone is refused'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      'Fresh Name',
      'Etc/GMT+3',
      '\x11',
      '00000000-0000-4000-8000-00000000d001',
      '1.0.0'
    )$$,
  'P0001',
  'invalid_time_zone',
  'a named fixed-offset time zone is refused'
);

select throws_ok(
  $$select public.create_account(
      'fresh_name',
      'Fresh Name',
      'Africa/Cairo',
      '\x11',
      '00000000-0000-4000-8000-00000000d002',
      '1.0.0'
    )$$,
  '23505',
  null,
  'a device ID that already exists fails account creation'
);

select is(
  (
    select count(*)::bigint
    from private.accounts
    where id = '00000000-0000-4000-8000-00000000a001'
  ),
  0::bigint,
  'a failed account creation leaves no accounts row'
);

select is(
  (
    select count(*)::bigint
    from private.devices
    where account_id = '00000000-0000-4000-8000-00000000a001'
  ),
  0::bigint,
  'a failed account creation leaves no devices row'
);

select is(
  public.create_account(
    'held_old',
    'Fresh Name',
    'Africa/Cairo',
    '\x11',
    '00000000-0000-4000-8000-00000000d001',
    '1.0.0',
    '+201000000000'
  ),
  '00000000-0000-4000-8000-00000000a001'::uuid,
  'an expired reservation can be used to create an account'
);

select is(
  (
    select username || ',' || display_name || ',' || phone || ',' ||
      open_messaging::text || ',' || time_zone || ',' || status
    from private.accounts
    where id = '00000000-0000-4000-8000-00000000a001'
  ),
  'held_old,Fresh Name,+201000000000,false,Africa/Cairo,active',
  'the new account stores the validated profile fields'
);

select is(
  (
    select platform || ',' || state || ',' || app_version
    from private.devices
    where id = '00000000-0000-4000-8000-00000000d001'
  ),
  'android,active,1.0.0',
  'the first phone is stored as an active Android device'
);

select is(
  (
    select a.identity_key = d.identity_key
    from private.accounts a
    join private.devices d on d.account_id = a.id
    where a.id = '00000000-0000-4000-8000-00000000a001'
  ),
  true,
  'the identity key is copied to the account and the first phone'
);

select tests.sign_in('00000000-0000-4000-8000-00000000a003');

select is(
  public.create_account(
    'second_user',
    'Second User',
    'UTC',
    '\x22',
    '00000000-0000-4000-8000-00000000d003',
    '1.0.0'
  ),
  '00000000-0000-4000-8000-00000000a003'::uuid,
  'account creation accepts UTC and an omitted phone'
);

select is(
  (
    select phone
    from private.accounts
    where id = '00000000-0000-4000-8000-00000000a003'
  ),
  null,
  'an omitted phone is stored as null'
);

-- Pre-account rate limit: 30 checks succeed, the 31st is refused.
delete from private.rate_limits
where account_id = '00000000-0000-4000-8000-00000000a004';

select tests.sign_in('00000000-0000-4000-8000-00000000a004');

select lives_ok(
  $$
    do $body$
    begin
      for i in 1..30 loop
        perform public.check_username('rate_name');
      end loop;
    end
    $body$;
  $$,
  'a pre-account user can make 30 username checks in an hour'
);

select throws_ok(
  $$select public.check_username('rate_name')$$,
  'P0001',
  'rate_limited',
  'the 31st pre-account username check is refused'
);

select is(
  tests.username_search_retry_at(),
  to_char(
    (
      (date_trunc('hour', now() at time zone 'UTC') + interval '1 hour')
    ),
    'YYYY-MM-DD"T"HH24:MI:SS"Z"'
  ),
  'the 31st username check returns the time the hour window ends'
);

select is(
  (
    select count
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-00000000a004'
      and action = 'username_searches_per_hour'
      and target = ''
  ),
  30::bigint,
  'the refused 31st check does not increase the count'
);

select is(
  public.create_account(
    'rate_user',
    'Rate User',
    'Africa/Cairo',
    '\x33',
    '00000000-0000-4000-8000-00000000d004',
    '1.0.0'
  ),
  '00000000-0000-4000-8000-00000000a004'::uuid,
  'account creation is not blocked by the username-search limit'
);

select is(
  (
    select count
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-00000000a004'
      and action = 'username_searches_per_hour'
      and target = ''
  ),
  30::bigint,
  'creating the account does not reset the pre-account search count'
);

select throws_ok(
  $$select public.check_username('another_ok')$$,
  'P0001',
  'rate_limited',
  'a later username check still uses the pre-account counter'
);

select ok(
  has_function_privilege('authenticated', 'public.check_username(text)', 'EXECUTE'),
  'a signed-in user can execute the username check wrapper'
);
select ok(
  has_function_privilege(
    'authenticated',
    'public.create_account(text, text, text, bytea, uuid, text, text)',
    'EXECUTE'
  ),
  'a signed-in user can execute the account creation wrapper'
);
select ok(
  not has_function_privilege('anon', 'public.check_username(text)', 'EXECUTE'),
  'anon cannot execute the username check wrapper'
);
select ok(
  not has_function_privilege(
    'anon',
    'public.create_account(text, text, text, bytea, uuid, text, text)',
    'EXECUTE'
  ),
  'anon cannot execute the account creation wrapper'
);
select ok(
  not has_function_privilege('public', 'public.check_username(text)', 'EXECUTE'),
  'public cannot execute the username check wrapper'
);
select ok(
  not has_function_privilege(
    'public',
    'public.create_account(text, text, text, bytea, uuid, text, text)',
    'EXECUTE'
  ),
  'public cannot execute the account creation wrapper'
);
select ok(
  not has_function_privilege(
    'service_role',
    'public.check_username(text)',
    'EXECUTE'
  ),
  'the secret role cannot execute the username check wrapper'
);
select ok(
  not has_function_privilege(
    'service_role',
    'public.create_account(text, text, text, bytea, uuid, text, text)',
    'EXECUTE'
  ),
  'the secret role cannot execute the account creation wrapper'
);
select ok(
  not has_function_privilege(
    'authenticated',
    'private.check_username(text)',
    'EXECUTE'
  ),
  'a signed-in user cannot execute the private username check'
);
select ok(
  not has_function_privilege(
    'authenticated',
    'private.create_account(text, text, text, bytea, uuid, text, text)',
    'EXECUTE'
  ),
  'a signed-in user cannot execute the private account creation'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relkind = 'r'
  ),
  true,
  'row level security stays enabled on every private table'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'private tables still have no row level security policies'
);

select * from finish();
rollback;
