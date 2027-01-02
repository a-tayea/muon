begin;

\ir harness.psql

select plan(34);

-- Short allowlist of public functions that may skip the caller check.
-- M2-01 wrappers check a signed-in user before an account or active phone
-- exists. M2-13's phone_status asks before this phone is known to be active.
-- Section 10.7 sign-in functions will be added here when they exist.
create function tests.caller_check_allowlist()
returns text[]
language sql
immutable
set search_path = ''
as $$
  select array['check_username', 'create_account', 'phone_status']::text[];
$$;

create function tests.strip_sql_noise(src text)
returns text
language plpgsql
immutable
set search_path = ''
as $$
declare
  i integer := 1;
  n integer := pg_catalog.length(src);
  cleaned text := '';
  depth integer;
  tag text;
  close_at integer;
  escape_string boolean;
begin
  while i <= n loop
    if pg_catalog.substr(src, i, 2) = '/*' then
      depth := 1;
      i := i + 2;
      while i <= n and depth > 0 loop
        if pg_catalog.substr(src, i, 2) = '/*' then
          depth := depth + 1;
          i := i + 2;
        elsif pg_catalog.substr(src, i, 2) = '*/' then
          depth := depth - 1;
          i := i + 2;
        else
          i := i + 1;
        end if;
      end loop;
      cleaned := cleaned || ' ';
      continue;
    end if;

    if pg_catalog.substr(src, i, 2) = '--' then
      i := i + 2;
      while i <= n and pg_catalog.substr(src, i, 1) <> E'\n' loop
        i := i + 1;
      end loop;
      cleaned := cleaned || ' ';
      continue;
    end if;

    if pg_catalog.substr(src, i, 1) = '''' then
      escape_string := i > 1
        and pg_catalog.lower(pg_catalog.substr(src, i - 1, 1)) = 'e'
        and (
          i = 2
          or pg_catalog.substr(src, i - 2, 1) !~ '[A-Za-z0-9_]'
        );
      i := i + 1;
      while i <= n loop
        if escape_string and pg_catalog.substr(src, i, 1) = '\' then
          i := i + 2;
        elsif pg_catalog.substr(src, i, 1) = '''' then
          if pg_catalog.substr(src, i + 1, 1) = '''' then
            i := i + 2;
          else
            i := i + 1;
            exit;
          end if;
        else
          i := i + 1;
        end if;
      end loop;
      cleaned := cleaned || ' ';
      continue;
    end if;

    if pg_catalog.substr(src, i, 1) = '"' then
      i := i + 1;
      while i <= n loop
        if pg_catalog.substr(src, i, 1) = '"' then
          if pg_catalog.substr(src, i + 1, 1) = '"' then
            i := i + 2;
          else
            i := i + 1;
            exit;
          end if;
        else
          i := i + 1;
        end if;
      end loop;
      cleaned := cleaned || ' ';
      continue;
    end if;

    if pg_catalog.substr(src, i, 1) = '$' then
      tag := (pg_catalog.regexp_match(
        pg_catalog.substr(src, i),
        '^\$[A-Za-z_][A-Za-z0-9_]*\$|^\$\$'
      ))[1];
      if tag is not null then
        close_at := pg_catalog.strpos(
          pg_catalog.substr(src, i + pg_catalog.length(tag)),
          tag
        );
        if close_at > 0 then
          i := i + pg_catalog.length(tag) + close_at + pg_catalog.length(tag) - 1;
          cleaned := cleaned || ' ';
          continue;
        end if;
      end if;
    end if;

    cleaned := cleaned || pg_catalog.substr(src, i, 1);
    i := i + 1;
  end loop;

  return cleaned;
end;
$$;

create function tests.body_calls_caller_check(function_oid oid)
returns boolean
language sql
stable
set search_path = ''
as $$
  select tests.strip_sql_noise((
    select p.prosrc
    from pg_catalog.pg_proc p
    where p.oid = function_oid
  )) ~ '(^|[^a-z0-9_])require_active_account\s*\(';
$$;

create function tests.function_calls_caller_check(function_oid oid)
returns boolean
language plpgsql
stable
set search_path = ''
as $$
declare
  body text;
  callee text;
  callee_oid oid;
  found_callee boolean := false;
begin
  if tests.body_calls_caller_check(function_oid) then
    return true;
  end if;

  body := tests.strip_sql_noise((
    select p.prosrc
    from pg_catalog.pg_proc p
    where p.oid = function_oid
  ));

  for callee in
    select distinct m[1]
    from pg_catalog.regexp_matches(body, 'private\.([a-z0-9_]+)\s*\(', 'g') as m
  loop
    found_callee := true;
    if not exists (
      select 1
      from pg_catalog.pg_proc p
      join pg_catalog.pg_namespace n on n.oid = p.pronamespace
      where n.nspname = 'private'
        and p.proname = callee
    ) then
      return false;
    end if;
    for callee_oid in
      select p.oid
      from pg_catalog.pg_proc p
      join pg_catalog.pg_namespace n on n.oid = p.pronamespace
      where n.nspname = 'private'
        and p.proname = callee
    loop
      if not tests.body_calls_caller_check(callee_oid) then
        return false;
      end if;
    end loop;
  end loop;

  return found_callee;
end;
$$;

do $$
begin
  perform tests.create_signed_in_user(
    '00000000-0000-4000-8000-000000000021',
    'caller@example.com'
  );
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values (
  '00000000-0000-4000-8000-000000000021',
  'callerone',
  'Caller One',
  'Africa/Cairo',
  '\x01',
  'active'
);

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
) values
  (
    '00000000-0000-4000-8000-0000000000b1',
    '00000000-0000-4000-8000-000000000021',
    'android',
    '1.0.0',
    'active',
    '\x11'
  ),
  (
    '00000000-0000-4000-8000-0000000000b2',
    '00000000-0000-4000-8000-000000000021',
    'android',
    '1.0.0',
    'waiting',
    '\x12'
  ),
  (
    '00000000-0000-4000-8000-0000000000b3',
    '00000000-0000-4000-8000-000000000021',
    'android',
    '1.0.0',
    'signed_out',
    '\x13'
  ),
  (
    '00000000-0000-4000-8000-0000000000b4',
    '00000000-0000-4000-8000-000000000021',
    'android',
    '1.0.0',
    'refused',
    '\x14'
  );

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b1')$$,
  'P0001',
  'not_signed_in',
  'no sign-in is refused'
);

do $$
begin
  perform set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000021', true);
  perform set_config('request.jwt.claim.role', 'authenticated', true);
  perform set_config(
    'request.jwt.claims',
    json_build_object(
      'sub', '00000000-0000-4000-8000-000000000021',
      'role', 'authenticated',
      'aud', 'authenticated'
    )::text,
    true
  );
end;
$$;

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b2')$$,
  'P0001',
  'device_not_active',
  'a waiting phone is refused'
);

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b3')$$,
  'P0001',
  'device_not_active',
  'a signed-out phone is refused'
);

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b4')$$,
  'P0001',
  'device_not_active',
  'a refused phone is refused'
);

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values (
  '00000000-0000-4000-8000-000000000022',
  'callertwo',
  'Caller Two',
  'Africa/Cairo',
  '\x02',
  'active'
);

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
) values (
  '00000000-0000-4000-8000-0000000000b5',
  '00000000-0000-4000-8000-000000000022',
  'android',
  '1.0.0',
  'active',
  '\x15'
);

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b5')$$,
  'P0001',
  'device_not_active',
  'another account''s active phone is refused'
);

select is(
  (private.require_active_account('00000000-0000-4000-8000-0000000000b1')).id,
  '00000000-0000-4000-8000-000000000021'::uuid,
  'an active phone is accepted and the account is returned'
);

update private.accounts
set status = 'suspended'
where id = '00000000-0000-4000-8000-000000000021';

select throws_ok(
  $$select private.require_active_account('00000000-0000-4000-8000-0000000000b1')$$,
  'P0001',
  'account_not_active',
  'a suspended account is refused'
);

update private.accounts
set status = 'active'
where id = '00000000-0000-4000-8000-000000000021';

select ok(
  not has_function_privilege(
    'authenticated',
    'private.require_active_account(uuid)',
    'EXECUTE'
  ),
  'a signed-in user cannot execute the private caller check'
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
  'the caller check is elevated and uses an empty search path'
);

update private.app_limits
set value = 2
where name = 'username_searches_per_hour';

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'username_searches_per_hour',
      ''
    )$$,
  'the first call in a window is counted'
);

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'username_searches_per_hour',
      null
    )$$,
  'a null target uses the empty account-wide bucket'
);

select is(
  (
    select count
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-000000000021'
      and action = 'username_searches_per_hour'
      and target = ''
  ),
  2::bigint,
  'two allowed calls store a count of 2'
);

select throws_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'username_searches_per_hour',
      ''
    )$$,
  'P0001',
  'rate_limited',
  'a call over the limit is refused'
);

select is(
  (
    select count
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-000000000021'
      and action = 'username_searches_per_hour'
      and target = ''
  ),
  2::bigint,
  'a refused call does not increase the count'
);

create function tests.rate_limit_retry_at()
returns text
language plpgsql
set search_path = ''
as $$
declare
  detail text;
begin
  begin
    perform private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'username_searches_per_hour',
      ''
    );
  exception
    when sqlstate 'P0001' then
      get stacked diagnostics detail = pg_exception_detail;
      return detail;
  end;
  return null;
end;
$$;

select is(
  tests.rate_limit_retry_at(),
  to_char(
    (
      (date_trunc('hour', now() at time zone 'UTC') + interval '1 hour')
    ),
    'YYYY-MM-DD"T"HH24:MI:SS"Z"'
  ),
  'rate_limited returns the time the hour window ends'
);

update private.app_limits
set value = 1
where name = 'messages_to_non_contact_per_person_per_day';

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'messages_to_non_contact_per_person_per_day',
      'person-a'
    )$$,
  'the first call for one target is counted'
);

select throws_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'messages_to_non_contact_per_person_per_day',
      'person-a'
    )$$,
  'P0001',
  'rate_limited',
  'the same target is refused after its own limit'
);

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'messages_to_non_contact_per_person_per_day',
      'person-b'
    )$$,
  'a different target has its own count'
);

update private.rate_limits
set window_start = window_start - interval '1 hour'
where account_id = '00000000-0000-4000-8000-000000000021'
  and action = 'username_searches_per_hour'
  and target = '';

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'username_searches_per_hour',
      ''
    )$$,
  'a new window starts the count again'
);

select is(
  (
    select count
    from private.rate_limits
    where account_id = '00000000-0000-4000-8000-000000000021'
      and action = 'username_searches_per_hour'
      and target = ''
      and window_start = date_trunc('hour', now() at time zone 'UTC') at time zone 'UTC'
  ),
  1::bigint,
  'the new window stores a count of 1'
);

update private.app_limits
set value = 1
where name = 'resend_requests_new_phone_first_day';

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'resend_requests_new_phone_first_day',
      ''
    )$$,
  'the first-day resend cap is counted'
);

select throws_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'resend_requests_new_phone_first_day',
      ''
    )$$,
  'P0001',
  'rate_limited',
  'the first-day resend cap is refused after its limit'
);

select lives_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'typing_signals_per_interval',
      'chat-a'
    )$$,
  'the first typing signal in the interval is counted'
);

select throws_ok(
  $$select private.enforce_rate_limit(
      '00000000-0000-4000-8000-000000000021',
      'typing_signals_per_interval',
      'chat-a'
    )$$,
  'P0001',
  'rate_limited',
  'a second typing signal in the same interval is refused'
);

create function public.probe_comment_only()
returns void
language plpgsql
as $$
begin
  -- require_active_account(
  null;
end;
$$;

create function public.probe_block_comment()
returns void
language plpgsql
as $$
begin
  /*
    require_active_account(
  */
  null;
end;
$$;

create function public.probe_string_only()
returns void
language plpgsql
as $$
begin
  raise exception 'require_active_account(';
end;
$$;

create function public.probe_nested_comment()
returns void
language plpgsql
as $$
begin
  /* outer
     /* inner */
     require_active_account(
  */
  null;
end;
$$;

create function public.probe_escape_string()
returns void
language plpgsql
as $$
begin
  raise exception E'foo\' require_active_account(';
end;
$$;

create function public.probe_quoted_identifier()
returns integer
language sql
as $$
  select 1 as "require_active_account(";
$$;

create function public.probe_dollar_quote()
returns void
language plpgsql
as $$
begin
  raise exception $m$require_active_account($m$;
end;
$$;

create function public.probe_real_call()
returns private.accounts
language sql
as $$
  select private.require_active_account('00000000-0000-4000-8000-0000000000b1');
$$;

select ok(
  not tests.function_calls_caller_check('public.probe_comment_only()'::regprocedure),
  'a public function that only mentions the caller check is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_block_comment()'::regprocedure),
  'a public function that only names the caller check in a block comment is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_string_only()'::regprocedure),
  'a public function that only names the caller check in a string is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_nested_comment()'::regprocedure),
  'a public function that only names the caller check in a nested block comment is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_escape_string()'::regprocedure),
  'a public function that only names the caller check in an escape string is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_quoted_identifier()'::regprocedure),
  'a public function that only names the caller check as a quoted identifier is treated as skipping it'
);

select ok(
  not tests.function_calls_caller_check('public.probe_dollar_quote()'::regprocedure),
  'a public function that only names the caller check in a dollar quote is treated as skipping it'
);

select ok(
  tests.function_calls_caller_check('public.probe_real_call()'::regprocedure),
  'a public function that calls the caller check is accepted'
);

drop function public.probe_comment_only();
drop function public.probe_block_comment();
drop function public.probe_string_only();
drop function public.probe_nested_comment();
drop function public.probe_escape_string();
drop function public.probe_quoted_identifier();
drop function public.probe_dollar_quote();
drop function public.probe_real_call();

select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.proname <> all (tests.caller_check_allowlist())
      and not tests.function_calls_caller_check(p.oid)
  ),
  0::bigint,
  'every public function checks the caller unless it is allowlisted'
);

select ok(
  (
    select p.prosecdef
      and p.proconfig @> array['search_path=""']
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname = 'enforce_rate_limit'
  ),
  'the rate limiter is elevated and uses an empty search path'
);

select * from finish();
rollback;
