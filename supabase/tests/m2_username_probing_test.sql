-- One user cannot ask whether usernames exist without limit, including by
-- making the request fail or roll back afterwards.
--
-- The default cap is username_searches_per_hour (30) plus 10 tries for
-- signing up. It is counted in one of 1024 sequences, picked by user ID.

begin;

\ir harness.psql

select plan(25);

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

-- An account creation attempt with everything but the name filled in.
create function tests.try_name(p_username text, p_device integer default 1)
returns uuid
language sql
set search_path = ''
as $$
  select public.create_account(
    p_username,
    'Some Name',
    'Africa/Cairo',
    '\x01',
    ('00000000-0000-4000-8000-0000000c0d' ||
      pg_catalog.lpad(p_device::text, 2, '0'))::uuid,
    '1.0.0'
  );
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

-- Runs a statement in a read-only transaction, as a GET request does.
create function tests.run_read_only(p_sql text)
returns text
language plpgsql
set search_path = ''
as $$
begin
  set local transaction_read_only = on;
  execute p_sql;
  raise exception 'answered' using errcode = 'ZZ001';
exception
  when others then
    return sqlstate;
end;
$$;

do $$
begin
  for i in 1..7 loop
    perform tests.create_signed_in_user(
      ('00000000-0000-4000-8000-0000000c000' || i)::uuid,
      'probe' || i || '@example.com'
    );
  end loop;
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values (
  '00000000-0000-4000-8000-0000000c0007',
  'someone',
  'Someone',
  'Africa/Cairo',
  '\x01',
  'active'
);

select is(
  (
    select count(*)::bigint
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relkind = 'S'
      and c.relname like 'username\_attempts\_%'
  ),
  1024::bigint,
  'there is a fixed number of counters, whatever the number of users'
);

select is(
  (
    select count(distinct private.username_attempt_sequence(
      ('00000000-0000-4000-8000-0000000c000' || i)::uuid
    ))
    from generate_series(1, 7) i
  ),
  7::bigint,
  'the users in this file do not share a counter'
);

-- A normal sign-up, choosing another name a few times.
select tests.sign_in('00000000-0000-4000-8000-0000000c0001');

do $$
begin
  for i in 1..5 loop
    begin
      perform tests.try_name('someone', 1);
    exception
      when sqlstate 'P0001' then
        null;
    end;
  end loop;
end;
$$;

select is(
  tests.try_name('newcomer', 1),
  '00000000-0000-4000-8000-0000000c0001'::uuid,
  'a sign-up works after five taken names'
);

-- Refused account creations count, although the error undoes the rest.
select tests.sign_in('00000000-0000-4000-8000-0000000c0002');

select lives_ok(
  $$
    do $body$
    begin
      for i in 1..40 loop
        begin
          perform tests.try_name('someone', 2);
          raise exception 'a taken name was accepted';
        exception
          when sqlstate 'P0001' then
            if sqlerrm <> 'username_taken' then
              raise;
            end if;
        end;
      end loop;
    end
    $body$;
  $$,
  '40 account creations can be told that a name is taken'
);

select throws_ok(
  $$select tests.try_name('someone', 2)$$,
  'P0001',
  'rate_limited',
  'the 41st is not told whether the name is taken'
);

select throws_ok(
  $$select tests.try_name('nobody_has_this', 2)$$,
  'P0001',
  'rate_limited',
  'the 41st is not told that a name is free either'
);

select is(
  (
    select count(*)::bigint
    from private.accounts
    where id = '00000000-0000-4000-8000-0000000c0002'
  ),
  0::bigint,
  'no account is made over the limit'
);

select throws_ok(
  $$select public.check_username('someone')$$,
  'P0001',
  'rate_limited',
  'the username check shares the limit with account creation'
);

select is(
  tests.retry_detail($$select tests.try_name('someone', 2)$$),
  to_char(
    date_trunc('hour', clock_timestamp() at time zone 'UTC') + interval '1 hour',
    'YYYY-MM-DD"T"HH24:MI:SS"Z"'
  ),
  'the refusal says when the hour ends'
);

-- A username check that is rolled back after it answered still counts.
select tests.sign_in('00000000-0000-4000-8000-0000000c0003');

select is(
  (
    select count(*)::bigint
    from generate_series(1, 40) i
    where tests.run_and_undo(
      $q$select public.check_username('someone')$q$
    ) = 'undone'
  ),
  40::bigint,
  '40 rolled-back username checks are answered'
);

select is(
  (
    select count(*)::bigint
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-0000000c0003'
  ),
  0::bigint,
  'the rolled-back checks left nothing in the counter table'
);

select is(
  tests.run_and_undo($$select public.check_username('someone')$$),
  'rate_limited',
  'the 41st rolled-back check is refused'
);

select throws_ok(
  $$select public.check_username('nobody_has_this')$$,
  'P0001',
  'rate_limited',
  'a check that would be committed is refused too'
);

-- An account creation that is rolled back after it succeeded still counts.
select tests.sign_in('00000000-0000-4000-8000-0000000c0004');

select is(
  (
    select count(*)::bigint
    from generate_series(1, 40) i
    where tests.run_and_undo(
      $q$select tests.try_name('nobody_has_this', 4)$q$
    ) = 'undone'
  ),
  40::bigint,
  '40 rolled-back account creations are answered'
);

select is(
  tests.run_and_undo($$select tests.try_name('nobody_has_this', 4)$$),
  'rate_limited',
  'the 41st rolled-back account creation is refused'
);

-- Searches up to their own limit leave 10 tries for signing up.
select tests.sign_in('00000000-0000-4000-8000-0000000c0005');

do $$
begin
  for i in 1..30 loop
    perform public.check_username('someone');
  end loop;
  for i in 1..20 loop
    begin
      perform public.check_username('someone');
    exception
      when sqlstate 'P0001' then
        null;
    end;
  end loop;
  for i in 1..9 loop
    begin
      perform tests.try_name('someone', 5);
    exception
      when sqlstate 'P0001' then
        null;
    end;
  end loop;
end;
$$;

select is(
  tests.try_name('tenth_try', 5),
  '00000000-0000-4000-8000-0000000c0005'::uuid,
  'after 30 searches and refused ones, the tenth name can still be taken'
);

-- A name that cannot exist costs nothing.
select tests.sign_in('00000000-0000-4000-8000-0000000c0006');

do $$
begin
  for i in 1..60 loop
    begin
      perform tests.try_name('No Good', 6);
    exception
      when sqlstate 'P0001' then
        null;
    end;
  end loop;
end;
$$;

select throws_ok(
  $$select tests.try_name('someone', 6)$$,
  'P0001',
  'username_taken',
  'badly formed names do not use up the tries'
);

-- A read-only request gets no answer.
select is(
  tests.run_read_only($$select public.check_username('someone')$$),
  '25006',
  'a read-only username check is not told a name is taken'
);

select is(
  tests.run_read_only($$select public.check_username('nobody_has_this')$$),
  '25006',
  'a read-only username check is not told a name is free'
);

select is(
  tests.run_read_only($$select tests.try_name('someone', 6)$$),
  '25006',
  'a read-only account creation is not told a name is taken'
);

select is(
  tests.run_read_only($$select tests.try_name('nobody_has_this', 6)$$),
  '25006',
  'a read-only account creation is not told a name is free'
);

-- The next hour starts again.
do $$
begin
  perform setval(
    private.username_attempt_sequence('00000000-0000-4000-8000-0000000c0002'),
    (floor(extract(epoch from clock_timestamp()) / 3600)::bigint - 1)
      * 1000000 + 41
  );
end;
$$;

select tests.sign_in('00000000-0000-4000-8000-0000000c0002');

select throws_ok(
  $$select tests.try_name('someone', 2)$$,
  'P0001',
  'username_taken',
  'a limit used up in the last hour does not refuse this one'
);

-- The cap follows the search limit.
update private.app_limits
set value = 1
where name = 'username_searches_per_hour';

select tests.sign_in('00000000-0000-4000-8000-0000000c0006');

do $$
begin
  -- The one name taken above was the first try of this user.
  for i in 2..11 loop
    begin
      perform tests.try_name('someone', 6);
    exception
      when sqlstate 'P0001' then
        null;
    end;
  end loop;
end;
$$;

select throws_ok(
  $$select tests.try_name('someone', 6)$$,
  'P0001',
  'rate_limited',
  'lowering the search limit lowers the cap'
);

select ok(
  not has_function_privilege(
    'authenticated',
    'private.charge_username_attempt()',
    'EXECUTE'
  ),
  'a signed-in user cannot execute the counter'
);

select ok(
  not exists (
    select 1
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    cross join (values ('authenticated'), ('anon'), ('service_role')) r (name)
    where n.nspname = 'private'
      and c.relkind = 'S'
      and c.relname like 'username\_attempts\_%'
      and has_sequence_privilege(r.name, c.oid, 'USAGE, SELECT, UPDATE')
  ),
  'no API role can touch a counter'
);

select * from finish();
rollback;
