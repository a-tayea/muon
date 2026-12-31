-- Two connections choosing the same username at once.
-- This file commits, because a second connection cannot see uncommitted rows.

\ir harness.psql

select plan(3);

create extension if not exists dblink with schema extensions;

drop function if exists tests.race_connect(text, uuid);
drop function if exists tests.race_collect(text);

delete from private.devices
where account_id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from private.accounts
where id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from private.rate_limits
where account_id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from auth.users
where id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);

select tests.create_signed_in_user(
  '00000000-0000-4000-8000-00000000b001',
  'race-one@example.com'
);
select tests.create_signed_in_user(
  '00000000-0000-4000-8000-00000000b002',
  'race-two@example.com'
);

create or replace function tests.race_connect(p_name text, p_user uuid)
returns void
language plpgsql
set search_path = ''
as $$
declare
  v_host text;
begin
  -- postgres is not a superuser here, so dblink must use a password.
  -- Loopback is trust auth, so connect through the server address instead.
  v_host := pg_catalog.host(pg_catalog.inet_server_addr());
  if v_host is null or v_host in ('127.0.0.1', '::1') then
    raise exception 'race test needs a password-authenticated database address';
  end if;

  perform extensions.dblink_connect(
    p_name,
    pg_catalog.format(
      'host=%s port=%s dbname=postgres user=postgres password=postgres',
      v_host,
      pg_catalog.current_setting('port')
    )
  );
  perform extensions.dblink_exec(
    p_name,
    pg_catalog.format(
      $cmd$
        do $body$
        begin
          perform set_config('request.jwt.claim.sub', %L, false);
          perform set_config('request.jwt.claim.role', 'authenticated', false);
          perform set_config('request.jwt.claims', %L, false);
          execute 'set role authenticated';
        end
        $body$;
      $cmd$,
      p_user::text,
      json_build_object(
        'sub', p_user::text,
        'role', 'authenticated',
        'aud', 'authenticated'
      )::text
    )
  );
end;
$$;

select tests.race_connect(
  'race_one',
  '00000000-0000-4000-8000-00000000b001'
);
select tests.race_connect(
  'race_two',
  '00000000-0000-4000-8000-00000000b002'
);

select extensions.dblink_send_query(
  'race_one',
  $$
    select public.create_account(
      'race_name',
      'Race User',
      'Africa/Cairo',
      '\x44',
      '00000000-0000-4000-8000-00000000d011',
      '1.0.0'
    )::text
  $$
);
select extensions.dblink_send_query(
  'race_two',
  $$
    select public.create_account(
      'race_name',
      'Race User',
      'Africa/Cairo',
      '\x55',
      '00000000-0000-4000-8000-00000000d012',
      '1.0.0'
    )::text
  $$
);

create or replace function tests.race_collect(p_name text)
returns text
language plpgsql
set search_path = ''
as $$
declare
  v_result text;
begin
  select result
    into v_result
  from extensions.dblink_get_result(p_name) as t(result text);
  perform extensions.dblink_get_result(p_name);
  return v_result;
exception
  when others then
    begin
      perform extensions.dblink_get_result(p_name);
    exception
      when others then
        null;
    end;
    return sqlerrm;
end;
$$;

create temp table race_results (
  result text
);

insert into race_results (result)
values
  (tests.race_collect('race_one')),
  (tests.race_collect('race_two'));

select is(
  (
    select count(*)::bigint
    from private.accounts
    where username = 'race_name'
  ),
  1::bigint,
  'exactly one account is created when two people choose the same username'
);

select is(
  (
    select count(*)::bigint
    from race_results
    where result in (
      '00000000-0000-4000-8000-00000000b001',
      '00000000-0000-4000-8000-00000000b002'
    )
  ),
  1::bigint,
  'exactly one of the two connections succeeds'
);

select is(
  (
    select count(*)::bigint
    from race_results
    where result like '%username_taken%'
  ),
  1::bigint,
  'the other connection gets a clear taken result'
);

select extensions.dblink_disconnect('race_one');
select extensions.dblink_disconnect('race_two');

delete from private.devices
where account_id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from private.accounts
where id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from private.rate_limits
where account_id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);
delete from auth.users
where id in (
  '00000000-0000-4000-8000-00000000b001',
  '00000000-0000-4000-8000-00000000b002'
);

drop function tests.race_connect(text, uuid);
drop function tests.race_collect(text);

select * from finish();
