begin;

\ir harness.psql

select plan(25);

select has_schema('private', 'private schema exists');
select has_table('private', 'app_limits', 'app_limits exists');
select has_column('private', 'app_limits', 'name', 'app_limits.name exists');
select has_column('private', 'app_limits', 'value', 'app_limits.value exists');
select col_is_pk('private', 'app_limits', 'name', 'name is the primary key');
select col_type_is('private', 'app_limits', 'value', 'bigint', 'value is bigint');
select col_not_null('private', 'app_limits', 'value', 'value is required');
select hasnt_table('public', 'app_limits', 'app_limits is not in the exposed public schema');

select results_eq(
  'select name, value from private.app_limits order by name',
  $$select name, value from (values
    ('add_request_intros_per_day'::text, 10::bigint),
    ('add_requests_per_day', 20::bigint),
    ('assistant_per_app_per_day', 90::bigint),
    ('assistant_per_person_per_day', 5::bigint),
    ('encrypted_size_allowance_bytes', 100000::bigint),
    ('group_invites_per_day', 30::bigint),
    ('group_member_limit', 25::bigint),
    ('groups_created_per_day', 10::bigint),
    ('hold_never_available_days', 90::bigint),
    ('image_or_file_bytes', 10000000::bigint),
    ('invite_link_use_attempts_per_hour', 10::bigint),
    ('invite_links_created_per_day', 10::bigint),
    ('kept_after_available_days', 30::bigint),
    ('key_package_claims_per_hour', 30::bigint),
    ('key_package_claims_per_person_per_day', 3::bigint),
    ('max_time_on_server_days', 120::bigint),
    ('media_download_days', 30::bigint),
    ('media_upload_bytes_per_day', 100000000::bigint),
    ('media_upload_files_per_day', 50::bigint),
    ('messages_per_day', 3000::bigint),
    ('messages_per_minute', 60::bigint),
    ('messages_to_non_contact_per_person_per_day', 20::bigint),
    ('mode_changes_per_hour', 60::bigint),
    ('old_key_sets_per_chat', 150::bigint),
    ('profile_views_per_hour', 300::bigint),
    ('reports_per_day', 10::bigint),
    ('resend_requests_new_phone_first_day', 5000::bigint),
    ('resend_requests_per_hour', 200::bigint),
    ('routine_key_changes_per_chat_per_day', 1::bigint),
    ('text_message_bytes', 32000::bigint),
    ('text_message_characters', 8000::bigint),
    ('typing_interval_seconds', 5::bigint),
    ('typing_signals_per_interval', 1::bigint),
    ('username_searches_per_hour', 30::bigint),
    ('voice_note_direct_bytes', 49000000::bigint),
    ('voice_note_group_bytes', 10000000::bigint)
  ) as expected(name, value)
  order by name$$,
  'app_limits is seeded with every limit and rate limit'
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
  'row level security is enabled on every private table'
);

select ok(
  (select count(*) from pg_tables where schemaname = 'private') > 0,
  'private has a table to protect'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'private tables have no row level security policies'
);

select ok(
  not has_schema_privilege('public', 'private', 'USAGE')
    and not has_schema_privilege('public', 'private', 'CREATE'),
  'public cannot use the private schema'
);
select ok(
  not has_schema_privilege('anon', 'private', 'USAGE')
    and not has_schema_privilege('anon', 'private', 'CREATE'),
  'anon cannot use the private schema'
);
select ok(
  not has_schema_privilege('authenticated', 'private', 'USAGE')
    and not has_schema_privilege('authenticated', 'private', 'CREATE'),
  'a signed-in user cannot use the private schema'
);
select ok(
  not has_schema_privilege('service_role', 'private', 'USAGE')
    and not has_schema_privilege('service_role', 'private', 'CREATE'),
  'the Data API secret role cannot use the private schema'
);

select is(
  (
    select count(*)::bigint
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    cross join (
      values ('public'), ('anon'), ('authenticated'), ('service_role')
    ) as roles(role_name)
    where n.nspname = 'private'
      and c.relkind = 'r'
      and (
        has_table_privilege(roles.role_name, c.oid, 'SELECT')
        or has_table_privilege(roles.role_name, c.oid, 'INSERT')
        or has_table_privilege(roles.role_name, c.oid, 'UPDATE')
        or has_table_privilege(roles.role_name, c.oid, 'DELETE')
      )
  ),
  0::bigint,
  'public, anon, signed-in users, and the secret role have no direct table access'
);

create function private._privilege_probe()
returns void
language sql
as 'select 1';

select ok(
  not has_function_privilege('public', 'private._privilege_probe()', 'EXECUTE'),
  'new private functions are not executable by public'
);
select ok(
  not has_function_privilege('anon', 'private._privilege_probe()', 'EXECUTE'),
  'new private functions are not executable by anon'
);
select ok(
  not has_function_privilege('authenticated', 'private._privilege_probe()', 'EXECUTE'),
  'new private functions are not executable by a signed-in user until granted'
);

drop function private._privilege_probe();

create table public._privilege_probe (id integer);

select ok(
  not has_table_privilege('anon', 'public._privilege_probe', 'SELECT'),
  'a new public table is not readable by anon'
);
select ok(
  not has_table_privilege('authenticated', 'public._privilege_probe', 'SELECT'),
  'a new public table is not readable by a signed-in user'
);

drop table public._privilege_probe;

select lives_ok(
  $$select tests.create_signed_in_user(
    '00000000-0000-4000-8000-000000000012',
    'signed-in@example.com'
  )$$,
  'a signed-in user can be created for the test'
);

select lives_ok(
  $$select tests.assert_signed_in_user_cannot_read_private(
    '00000000-0000-4000-8000-000000000012'
  )$$,
  'a signed-in user cannot read any table in private'
);

select lives_ok(
  $$select tests.assert_private_not_exposed()$$,
  'private is not exposed through the Data API'
);

select * from finish();
rollback;
