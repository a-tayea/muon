begin;

\ir harness.psql

select plan(16);

select has_table('private', 'accounts', 'accounts exists');
select has_table('private', 'reserved_usernames', 'reserved_usernames exists');
select has_table('private', 'devices', 'devices exists');
select has_table('private', 'key_packages', 'key_packages exists');

select lives_ok(
  $$insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000014',
      'caseuser',
      'Case User',
      'Africa/Cairo',
      '\x01',
      'active'
    )$$,
  'a lowercase username is accepted'
);

select throws_ok(
  $$insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000015',
      'CaseUser',
      'Other User',
      'Africa/Cairo',
      '\x02',
      'active'
    )$$,
  '23514',
  null,
  'the same username in different letter case is refused'
);

select throws_ok(
  $$insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000016',
      'caseuser',
      'Other User',
      'Africa/Cairo',
      '\x03',
      'active'
    )$$,
  '23505',
  null,
  'the same lowercase username is refused'
);

select throws_ok(
  $$insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000017',
      'zoneuser',
      'Zone User',
      '+02:00',
      '\x04',
      'active'
    )$$,
  '23514',
  null,
  'a fixed time zone offset is refused'
);

select lives_ok(
  $$insert into private.devices (
      id, account_id, platform, app_version, state, identity_key
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000014',
      'android',
      '1.0.0',
      'active',
      '\x11'
    )$$,
  'the first active phone is accepted'
);

select throws_ok(
  $$insert into private.devices (
      id, account_id, platform, app_version, state, identity_key
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-000000000014',
      'android',
      '1.0.0',
      'active',
      '\x12'
    )$$,
  '23505',
  null,
  'a second active phone is refused'
);

select lives_ok(
  $$insert into private.devices (
      id, account_id, platform, app_version, state, identity_key
    ) values
      (
        '00000000-0000-4000-8000-0000000000a3',
        '00000000-0000-4000-8000-000000000014',
        'android',
        '1.0.0',
        'waiting',
        '\x13'
      ),
      (
        '00000000-0000-4000-8000-0000000000a4',
        '00000000-0000-4000-8000-000000000014',
        'android',
        '1.0.0',
        'waiting',
        '\x14'
      )$$,
  'several waiting phones are accepted'
);

select lives_ok(
  $$insert into private.key_packages (device_id, package, expires_at)
    values (
      '00000000-0000-4000-8000-0000000000a1',
      '\x21',
      now() + interval '1 day'
    )$$,
  'a key package can be stored for a device'
);

select lives_ok(
  $$delete from private.devices
    where id = '00000000-0000-4000-8000-0000000000a1'$$,
  'a device can be deleted'
);

select is(
  (
    select count(*)::bigint
    from private.key_packages
    where device_id = '00000000-0000-4000-8000-0000000000a1'
  ),
  0::bigint,
  'deleting a device deletes its key packages'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in (
        'accounts',
        'reserved_usernames',
        'devices',
        'key_packages'
      )
  ),
  true,
  'row level security is enabled on the account tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'account tables have no row level security policies'
);

select * from finish();
rollback;
