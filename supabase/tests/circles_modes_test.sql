begin;

\ir harness.psql

select plan(45);

select has_table('private', 'circles', 'circles exists');
select has_table('private', 'circle_modes', 'circle_modes exists');
select has_table('private', 'mode_schedules', 'mode_schedules exists');
select has_table('private', 'catch_up_times', 'catch_up_times exists');

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000031',
    'circleone',
    'Circle One',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000032',
    'circletwo',
    'Circle Two',
    'America/New_York',
    '\x02',
    'active'
  );

select lives_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      true,
      '\x10',
      true,
      true,
      false
    )$$,
  'a main circle is accepted'
);

select is(
  (
    select effective_mode
    from private.circle_modes
    where circle_id = '00000000-0000-4000-8000-0000000000c1'
  ),
  'available',
  'creating a circle creates its mode row'
);

select throws_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c2',
      '00000000-0000-4000-8000-000000000031',
      true,
      '\x11',
      true,
      true,
      true
    )$$,
  '23505',
  null,
  'a second main circle is refused'
);

select lives_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, bio, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c3',
      '00000000-0000-4000-8000-000000000031',
      false,
      '\x12',
      repeat('a', 200),
      true,
      false,
      false
    )$$,
  'a 200-character bio is accepted'
);

select throws_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, bio, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c4',
      '00000000-0000-4000-8000-000000000031',
      false,
      '\x13',
      repeat('a', 201),
      true,
      false,
      false
    )$$,
  '23514',
  null,
  'a bio longer than 200 characters is refused'
);

select throws_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000c1'$$,
  '23514',
  null,
  'the main circle cannot be deleted'
);

select throws_ok(
  $$
    update private.circles
    set is_main = false
    where id = '00000000-0000-4000-8000-0000000000c1';
    set constraints all immediate;
  $$,
  '23514',
  null,
  'clearing is_main without another main circle is refused'
);

select throws_ok(
  $$delete from private.circle_modes
    where circle_id = '00000000-0000-4000-8000-0000000000c1'$$,
  '23514',
  null,
  'a circle cannot lose its mode row'
);

select lives_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c5',
      '00000000-0000-4000-8000-000000000032',
      true,
      '\x14',
      true,
      true,
      true
    )$$,
  'another account can have its own main circle'
);

select throws_ok(
  $$
    update private.circles
    set is_main = false
    where id = '00000000-0000-4000-8000-0000000000c5';
    delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000c5';
    set constraints all immediate;
  $$,
  '23514',
  null,
  'unsetting is_main and deleting the last circle is refused'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000032',
      'quiet',
      127,
      time '09:00',
      time '17:00',
      true
    )$$,
  '23503',
  null,
  'a schedule cannot be filed under another person''s circle'
);

select throws_ok(
  $$insert into private.catch_up_times (
      id, circle_id, account_id, days, release_at
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000032',
      127,
      time '12:00'
    )$$,
  '23503',
  null,
  'a catch-up time cannot be filed under another person''s circle'
);

select throws_ok(
  $$insert into private.circle_modes (
      circle_id, account_id, effective_mode
    ) values (
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000032',
      'available'
    )$$,
  '23505',
  null,
  'a second mode row for the same circle is refused'
);

select throws_ok(
  $$update private.circle_modes
    set effective_mode = 'away'
    where circle_id = '00000000-0000-4000-8000-0000000000c1'$$,
  '23514',
  null,
  'an unknown effective mode is refused'
);

select throws_ok(
  $$update private.circle_modes
    set override_ends_at = now()
    where circle_id = '00000000-0000-4000-8000-0000000000c1'$$,
  '23514',
  null,
  'an override end without an override mode is refused'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      'available',
      127,
      time '09:00',
      time '17:00',
      true
    )$$,
  '23514',
  null,
  'a schedule cannot use available'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a3',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      'quiet',
      0,
      time '09:00',
      time '17:00',
      true
    )$$,
  '23514',
  null,
  'a schedule with no weekday is refused'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a4',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      'quiet',
      128,
      time '09:00',
      time '17:00',
      true
    )$$,
  '23514',
  null,
  'a schedule with an eighth weekday bit is refused'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a5',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      'quiet',
      127,
      time '09:00',
      time '09:00',
      true
    )$$,
  '23514',
  null,
  'a schedule whose start and end are the same is refused'
);

select throws_ok(
  $$insert into private.catch_up_times (
      id, circle_id, account_id, days, release_at
    ) values (
      '00000000-0000-4000-8000-0000000000b2',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      0,
      time '12:00'
    )$$,
  '23514',
  null,
  'a catch-up time with no weekday is refused'
);

select throws_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a6',
      '00000000-0000-4000-8000-0000000000c3',
      '00000000-0000-4000-8000-000000000031',
      'catch_up',
      127,
      time '08:00',
      time '20:00',
      true
    )$$,
  '23514',
  null,
  'catch-up cannot be scheduled without a release time'
);

select throws_ok(
  $$update private.circle_modes
    set override_mode = 'catch_up'
    where circle_id = '00000000-0000-4000-8000-0000000000c3'$$,
  '23514',
  null,
  'catch-up cannot be switched on by override without a release time'
);

select lives_ok(
  $$insert into private.catch_up_times (
      id, circle_id, account_id, days, release_at
    ) values (
      '00000000-0000-4000-8000-0000000000b3',
      '00000000-0000-4000-8000-0000000000c3',
      '00000000-0000-4000-8000-000000000031',
      127,
      time '12:00'
    )$$,
  'a catch-up release time can be stored'
);

select lives_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a7',
      '00000000-0000-4000-8000-0000000000c3',
      '00000000-0000-4000-8000-000000000031',
      'catch_up',
      127,
      time '08:00',
      time '20:00',
      true
    )$$,
  'catch-up can be scheduled when a release time exists'
);

select throws_ok(
  $$delete from private.catch_up_times
    where id = '00000000-0000-4000-8000-0000000000b3'$$,
  '23514',
  null,
  'the last catch-up release time cannot be removed while catch-up is on'
);

select throws_ok(
  $$update private.catch_up_times
    set
      circle_id = '00000000-0000-4000-8000-0000000000c1',
      account_id = '00000000-0000-4000-8000-000000000031'
    where id = '00000000-0000-4000-8000-0000000000b3'$$,
  '23514',
  null,
  'moving the last catch-up time off a circle is refused while catch-up is on'
);

select lives_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000c3'$$,
  'a circle that is not main can be deleted'
);

select lives_ok(
  $$insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000033',
      'circlethree',
      'Circle Three',
      'UTC',
      '\x03',
      'active'
    );
    insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c6',
      '00000000-0000-4000-8000-000000000033',
      true,
      '\x15',
      true,
      true,
      true
    );
    insert into private.catch_up_times (
      id, circle_id, account_id, days, release_at
    ) values (
      '00000000-0000-4000-8000-0000000000b6',
      '00000000-0000-4000-8000-0000000000c6',
      '00000000-0000-4000-8000-000000000033',
      127,
      time '12:00'
    );
    update private.circle_modes
    set override_mode = 'catch_up'
    where circle_id = '00000000-0000-4000-8000-0000000000c6';
  $$,
  'an account with a main circle can be stored'
);

select throws_ok(
  $$
    insert into private.accounts (
      id, username, display_name, time_zone, identity_key, status
    ) values (
      '00000000-0000-4000-8000-000000000034',
      'circlefour',
      'Circle Four',
      'UTC',
      '\x04',
      'active'
    );
    insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000c7',
      '00000000-0000-4000-8000-000000000034',
      false,
      '\x16',
      true,
      true,
      true
    );
    set constraints all immediate;
  $$,
  '23514',
  null,
  'an account cannot keep circles without a main circle'
);

select lives_ok(
  $$
    delete from private.accounts
    where id = '00000000-0000-4000-8000-000000000033';
    set constraints all immediate;
  $$,
  'deleting an account also deletes its main circle'
);

select is(
  (
    select count(*)::bigint
    from private.circles
    where id = '00000000-0000-4000-8000-0000000000c6'
  ),
  0::bigint,
  'the deleted account has no circles left'
);

select lives_ok(
  $$insert into private.mode_schedules (
      id, circle_id, account_id, mode, days, starts_at, ends_at, enabled
    ) values (
      '00000000-0000-4000-8000-0000000000a8',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000031',
      'dnd',
      1,
      time '22:00',
      time '07:00',
      true
    )$$,
  'a midnight-crossing schedule is accepted'
);

select is(
  (
    private.recalculate_circle_mode(
      '00000000-0000-4000-8000-0000000000c1',
      '2026-06-15T23:00:00Z'::timestamptz
    )
  ).effective_mode,
  'dnd',
  'recalculate stores the midnight-crossing mode from the circle tables'
);

select is(
  (
    select next_change_at
    from private.circle_modes
    where circle_id = '00000000-0000-4000-8000-0000000000c1'
  ),
  '2026-06-16T04:00:00Z'::timestamptz,
  'recalculate stores next_change_at in the account zone'
);

select ok(
  (
    select i.indisunique and pg_get_expr(i.indpred, i.indrelid) is not null
    from pg_index i
    join pg_class c on c.oid = i.indexrelid
    join pg_class t on t.oid = i.indrelid
    join pg_namespace n on n.oid = t.relnamespace
    where n.nspname = 'private'
      and t.relname = 'circles'
      and c.relname = 'circles_one_main_per_account'
  ),
  'one main circle per account is a partial unique index'
);

select ok(
  exists (
    select 1
    from pg_index i
    join pg_class c on c.oid = i.indexrelid
    join pg_class t on t.oid = i.indrelid
    join pg_namespace n on n.oid = t.relnamespace
    where n.nspname = 'private'
      and t.relname = 'circle_modes'
      and c.relname = 'circle_modes_next_change_at_idx'
      and pg_get_expr(i.indpred, i.indrelid) is not null
  ),
  'next_change_at has a partial index where it is not null'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in (
        'circles',
        'circle_modes',
        'mode_schedules',
        'catch_up_times'
      )
  ),
  true,
  'row level security is enabled on the circle tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'circle tables have no row level security policies'
);

select ok(
  not has_table_privilege('authenticated', 'private.circles', 'SELECT')
    and not has_table_privilege('authenticated', 'private.circle_modes', 'SELECT')
    and not has_table_privilege('authenticated', 'private.mode_schedules', 'SELECT')
    and not has_table_privilege('authenticated', 'private.catch_up_times', 'SELECT'),
  'a signed-in user cannot read the circle tables'
);

select is(
  private.instant_for_local(
    'America/New_York',
    timestamp '2026-03-08 02:30:00'
  ),
  '2026-03-08T07:00:00Z'::timestamptz,
  'a skipped local time moves to the next valid time'
);

select is(
  private.instant_for_local(
    'America/New_York',
    timestamp '2026-11-01 01:30:00'
  ),
  '2026-11-01T05:30:00Z'::timestamptz,
  'a repeated local time uses the first occurrence'
);

select * from finish();
rollback;
