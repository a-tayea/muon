-- The caller's own profile: edits, and a username change once every 90 days.

begin;

\ir harness.psql

select plan(29);

create function tests.uid(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-0000000012' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.device(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-0000000012d' || p_n)::uuid;
$$;

create function tests.sign_in(p_n integer)
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', tests.uid(p_n)::text, true);
  perform set_config('request.jwt.claim.role', 'authenticated', true);
  perform set_config(
    'request.jwt.claims',
    json_build_object('sub', tests.uid(p_n), 'role', 'authenticated')::text,
    true
  );
end;
$$;

create function tests.rename(p_n integer, p_username text)
returns jsonb
language sql
set search_path = ''
as $$
  select public.change_username(tests.device(p_n), p_username);
$$;

create function tests.retry_detail(p_sql text)
returns text
language plpgsql
set search_path = ''
as $$
declare
  v_detail text;
begin
  execute p_sql;
  return null;
exception
  when sqlstate 'P0001' then
    get stacked diagnostics v_detail = pg_exception_detail;
    return v_detail;
end;
$$;

-- Runs a statement and undoes it, as a caller who makes the request fail
-- after the answer is known would. Returns the error, or 'undone'.
create function tests.run_and_undo(p_sql text)
returns text
language plpgsql
set search_path = ''
as $$
begin
  execute p_sql;
  raise exception 'undone' using errcode = 'ZZ001';
exception
  when sqlstate 'ZZ001' then
    return 'undone';
  when others then
    return sqlerrm;
end;
$$;

do $$
begin
  for i in 1..3 loop
    perform tests.create_signed_in_user(
      tests.uid(i), 'profile' || i || '@example.com'
    );
    insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      tests.uid(i), 'person' || i, 'Person ' || i, 'Africa/Cairo', '\x01',
      'active'
    );
    insert into private.devices (
      id, account_id, platform, app_version, state, identity_key
    ) values (
      tests.device(i), tests.uid(i), 'android', '1.0.0', 'active', '\x01'
    );
  end loop;
end;
$$;

select tests.sign_in(1);

select is(
  public.my_profile(tests.device(1)),
  '{"username":"person1","username_changed_at":null,"display_name":"Person 1",
    "phone":null,"open_messaging":false}'::jsonb,
  'my_profile returns the caller''s own profile'
);

select is(
  public.update_profile(
    tests.device(1), 'New Name', '+20 100 000', true
  ) - 'username_changed_at',
  '{"username":"person1","display_name":"New Name","phone":"+20 100 000",
    "open_messaging":true}'::jsonb,
  'name, phone number and open messaging are saved'
);

select is(
  public.update_profile(tests.device(1), p_phone => '')
    - 'username_changed_at',
  '{"username":"person1","display_name":"New Name","phone":null,
    "open_messaging":true}'::jsonb,
  'an empty phone number removes it, and what is left out stays'
);

select throws_ok(
  $$select public.update_profile(tests.device(1), '')$$,
  'P0001', 'invalid_display_name', 'an empty name is refused'
);

select throws_ok(
  $$select public.update_profile(tests.device(1), repeat('a', 51))$$,
  'P0001', 'invalid_display_name', 'a name over 50 characters is refused'
);

select throws_ok(
  $$select public.update_profile(tests.device(1), p_phone => repeat('1', 33))$$,
  'P0001', 'invalid_phone', 'a phone number over 32 characters is refused'
);

select throws_ok(
  $$select tests.rename(1, 'Bad Name')$$,
  'P0001', 'invalid_username', 'a badly formed username is refused'
);

select throws_ok(
  $$select tests.rename(1, 'person2')$$,
  'P0001', 'username_taken', 'a taken username is refused'
);

select throws_ok(
  $$select tests.rename(1, 'admin')$$,
  'P0001', 'username_taken', 'a reserved username is refused'
);

select is(
  tests.rename(1, 'person1') ->> 'username_changed_at',
  null,
  'keeping the same name is not a change'
);

select is(
  tests.rename(1, 'first_new') ->> 'username',
  'first_new',
  'the first change is allowed at once'
);

select is(
  (
    select released_by::text || ' ' || (reserved_until = now() + interval '90 days')
    from private.reserved_usernames
    where username = 'person1'
  ),
  tests.uid(1)::text || ' true',
  'the old name is reserved for 90 days for its owner'
);

select throws_ok(
  $$select tests.rename(1, 'second_new')$$,
  'P0001', 'username_change_too_soon', 'a second change within 90 days is refused'
);

select is(
  tests.retry_detail($$select tests.rename(1, 'second_new')$$),
  to_char(
    (now() + interval '90 days') at time zone 'UTC',
    'YYYY-MM-DD"T"HH24:MI:SS"Z"'
  ),
  'the refusal says when the change becomes possible'
);

select throws_ok(
  $$select tests.rename(1, 'person2')$$,
  'P0001', 'username_change_too_soon',
  'while waiting, nobody is told that a name is taken'
);

select lives_ok(
  $$select tests.rename(1, 'first_new')$$,
  'asking again for the new name succeeds, as after a lost reply'
);

select tests.sign_in(2);

select throws_ok(
  $$select tests.rename(2, 'person1')$$,
  'P0001', 'username_taken', 'another person cannot take the released name'
);

update private.accounts
set username_changed_at = now() - interval '89 days'
where id = tests.uid(1);

select tests.sign_in(1);

select throws_ok(
  $$select tests.rename(1, 'person1')$$,
  'P0001', 'username_change_too_soon', 'after 89 days it is still refused'
);

update private.accounts
set username_changed_at = now() - interval '90 days'
where id = tests.uid(1);

select is(
  tests.rename(1, 'person1') ->> 'username',
  'person1',
  'after 90 days the owner can take the old name back'
);

select is(
  (
    select string_agg(username, ',')
    from private.reserved_usernames
    where released_by = tests.uid(1)
  ),
  'first_new',
  'the name taken back is no longer reserved, and the one given up is'
);

-- Probing through changes that are rolled back is counted.
select tests.sign_in(3);

select is(
  (
    select count(*)::bigint
    from generate_series(1, 40) i
    where tests.run_and_undo(
      $q$select tests.rename(3, 'nobody_has_this')$q$
    ) = 'undone'
  ),
  40::bigint,
  '40 rolled-back changes are answered'
);

select is(
  tests.run_and_undo($$select tests.rename(3, 'nobody_has_this')$$),
  'rate_limited',
  'the 41st is not told whether the name is free'
);

select throws_ok(
  $$select tests.rename(3, 'person2')$$,
  'P0001', 'rate_limited', 'nor that a name is taken'
);

select throws_ok(
  $$select public.check_username('person2')$$,
  'P0001', 'rate_limited', 'the counter is the one the username check uses'
);

select throws_ok(
  $$select public.my_profile(tests.device(1))$$,
  'P0001', 'device_not_active', 'another user''s phone is refused'
);

select throws_ok(
  $$select public.update_profile(tests.device(1), 'Someone')$$,
  'P0001', 'device_not_active', 'and cannot be used to edit'
);

select throws_ok(
  $$select tests.rename(1, 'stolen')$$,
  'P0001', 'device_not_active', 'or to change a username'
);

select set_config('request.jwt.claim.sub', '', true);
select set_config('request.jwt.claims', '', true);

select throws_ok(
  $$select public.my_profile(tests.device(1))$$,
  'P0001', 'not_signed_in', 'nobody signed in is refused'
);

select ok(
  has_function_privilege('authenticated', 'public.change_username(uuid, text)', 'EXECUTE')
  and not has_function_privilege('anon', 'public.change_username(uuid, text)', 'EXECUTE')
  and not has_function_privilege('anon', 'public.update_profile(uuid, text, text, boolean)', 'EXECUTE')
  and not has_function_privilege('anon', 'public.my_profile(uuid)', 'EXECUTE')
  and not has_function_privilege('authenticated', 'private.change_username(uuid, text)', 'EXECUTE'),
  'only signed-in users can call the public functions'
);

select * from finish();
rollback;
