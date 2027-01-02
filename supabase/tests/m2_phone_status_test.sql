-- How the calling phone stands. It answers only, so signing in elsewhere never
-- changes the first phone.

begin;

\ir harness.psql

select plan(11);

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
    json_build_object('sub', p_user, 'role', 'authenticated')::text,
    true
  );
end;
$$;

select tests.sign_in('00000000-0000-4000-8000-000000001301');

select is(
  public.phone_status('00000000-0000-4000-8000-0000000013d1'),
  'no_account',
  'a new user has no account'
);
select is(public.phone_status(null), 'no_account', 'with or without a phone');

select public.create_account(
  'first_phone', 'Ahmed', 'Africa/Cairo', '\x01',
  '00000000-0000-4000-8000-0000000013d1', '1.0.0'
);

create temp table before_second as
  select d.* from private.devices d;

select is(
  public.phone_status('00000000-0000-4000-8000-0000000013d1'),
  'active',
  'the first phone is active'
);
select is(
  public.phone_status('00000000-0000-4000-8000-0000000013d2'),
  'not_active',
  'a second phone is not'
);
select is(public.phone_status(null), 'not_active', 'nor is an unnamed one');

select results_eq(
  'select * from private.devices',
  'select * from before_second',
  'asking changes no phone'
);
select throws_ok(
  $$select public.create_account(
    'second_phone', 'Ahmed', 'Africa/Cairo', '\x02',
    '00000000-0000-4000-8000-0000000013d2', '1.0.0')$$,
  'P0001',
  'account_exists',
  'a second phone cannot take the account'
);
select results_eq(
  'select * from private.devices',
  'select * from before_second',
  'and the first phone is unchanged'
);

select tests.sign_in('00000000-0000-4000-8000-000000001302');
select is(
  public.phone_status('00000000-0000-4000-8000-0000000013d1'),
  'no_account',
  'another user learns nothing of the phone'
);

select set_config('request.jwt.claim.sub', '', true);
select set_config('request.jwt.claims', '', true);
select throws_ok(
  $$select public.phone_status(null)$$,
  'P0001',
  'not_signed_in',
  'nobody signed out may ask'
);

select ok(
  not has_function_privilege('anon', 'public.phone_status(uuid)', 'execute')
  and has_function_privilege(
    'authenticated', 'public.phone_status(uuid)', 'execute'
  ),
  'only signed-in users may call it'
);

select * from finish();

rollback;
