begin;

\ir harness.psql

select plan(64);

select has_table('private', 'media_objects', 'media_objects exists');
select has_table('private', 'media_grants', 'media_grants exists');
select has_table('private', 'account_events', 'account_events exists');
select has_table('private', 'push_jobs', 'push_jobs exists');
select has_table('private', 'reports', 'reports exists');

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000081',
    'mediaone',
    'Media One',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000082',
    'mediatwo',
    'Media Two',
    'America/New_York',
    '\x02',
    'active'
  );

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (
    '00000000-0000-4000-8000-0000000000e8',
    '00000000-0000-4000-8000-000000000081',
    true,
    '\x10',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000e9',
    '00000000-0000-4000-8000-000000000082',
    true,
    '\x11',
    true,
    true,
    true
  );

insert into private.chats (
  id, kind, direct_low, direct_high, crypto_group_id, current_epoch
) values (
  '00000000-0000-4000-8000-0000000000c8',
  'direct',
  '00000000-0000-4000-8000-000000000081',
  '00000000-0000-4000-8000-000000000082',
  '\x21',
  0
);

select lives_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values
      (
        '00000000-0000-4000-8000-0000000000a1',
        '00000000-0000-4000-8000-000000000081',
        '00000000-0000-4000-8000-0000000000c8',
        'voice',
        'media-voice',
        1000
      ),
      (
        '00000000-0000-4000-8000-0000000000a2',
        '00000000-0000-4000-8000-000000000081',
        '00000000-0000-4000-8000-0000000000c8',
        'image',
        'media-image',
        1000
      ),
      (
        '00000000-0000-4000-8000-0000000000a3',
        '00000000-0000-4000-8000-000000000081',
        '00000000-0000-4000-8000-0000000000c8',
        'file',
        'media-file',
        1000
      )$$,
  'voice, image and file objects can be stored'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000a4',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000c8',
      'text',
      'media-text',
      1000
    )$$,
  '23514',
  null,
  'a media object with a non-media label is refused'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes, status
    ) values (
      '00000000-0000-4000-8000-0000000000a5',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      'media-ready',
      1000,
      'ready'
    )$$,
  '23514',
  null,
  'an unknown media status is refused'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000a6',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      'media-voice',
      1000
    )$$,
  '23505',
  null,
  'the same storage path cannot be stored twice'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000a7',
      '00000000-0000-4000-8000-000000000099',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      'media-missing-uploader',
      1000
    )$$,
  '23503',
  null,
  'a media object cannot name a missing uploader'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000a8',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000cc',
      'file',
      'media-missing-chat',
      1000
    )$$,
  '23503',
  null,
  'a media object cannot name a missing chat'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000a9',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      '',
      1000
    )$$,
  '23514',
  null,
  'an empty storage path is refused'
);

select throws_ok(
  $$insert into private.media_objects (
      id, uploader_id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000aa',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      'media-zero-size',
      0
    )$$,
  '23514',
  null,
  'a media object with size 0 is refused'
);

select throws_ok(
  $$insert into private.media_objects (
      id, chat_id, label, storage_path, size_bytes
    ) values (
      '00000000-0000-4000-8000-0000000000ab',
      '00000000-0000-4000-8000-0000000000c8',
      'file',
      'media-no-uploader',
      1000
    )$$,
  '23514',
  null,
  'a new media object needs an uploader'
);

select lives_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000082',
      'waiting'
    )$$,
  'a waiting grant can be stored'
);

select throws_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000082',
      'waiting'
    )$$,
  '23505',
  null,
  'the same media and recipient cannot have two grants'
);

select throws_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-000000000082',
      'closed'
    )$$,
  '23514',
  null,
  'an unknown grant state is refused'
);

select throws_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state, opened_at
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-000000000082',
      'waiting',
      now()
    )$$,
  '23514',
  null,
  'a waiting grant cannot have opened_at'
);

select throws_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-000000000082',
      'open'
    )$$,
  '23514',
  null,
  'an open grant needs opened_at'
);

select lives_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state, opened_at
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-000000000082',
      'open',
      now()
    )$$,
  'an open grant with opened_at is accepted'
);

select lives_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a3',
      '00000000-0000-4000-8000-000000000081',
      'done'
    )$$,
  'a done grant can have no opened_at'
);

select lives_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state, opened_at
    ) values (
      '00000000-0000-4000-8000-0000000000a3',
      '00000000-0000-4000-8000-000000000082',
      'done',
      now()
    )$$,
  'a done grant can keep opened_at'
);

select throws_ok(
  $$insert into private.media_grants (
      media_id, recipient_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000099',
      'waiting'
    )$$,
  '23503',
  null,
  'a grant cannot name a missing recipient'
);

select lives_ok(
  $$insert into private.account_events (account_id, kind, payload)
    select
      '00000000-0000-4000-8000-000000000081',
      kind,
      '{"id":"00000000-0000-4000-8000-0000000000aa"}'::jsonb
    from unnest(array[
      'message_released',
      'message_delivered',
      'message_read',
      'message_expired',
      'resend_requested',
      'request_received',
      'request_accepted',
      'group_invite_received',
      'members_changed',
      'group_changed',
      'face_changed',
      'new_phone_waiting',
      'send_again_offer',
      'chat_repaired'
    ]) as kind$$,
  'every section 9 event kind can be stored'
);

select throws_ok(
  $$insert into private.account_events (account_id, kind)
    values (
      '00000000-0000-4000-8000-000000000081',
      'request_declined'
    )$$,
  '23514',
  null,
  'there is no declined add-request event'
);

select throws_ok(
  $$insert into private.account_events (account_id, kind)
    values (
      '00000000-0000-4000-8000-000000000081',
      'message_sent'
    )$$,
  '23514',
  null,
  'an unknown event kind is refused'
);

select throws_ok(
  $$insert into private.account_events (account_id, kind, payload)
    values (
      '00000000-0000-4000-8000-000000000081',
      'face_changed',
      '[]'::jsonb
    )$$,
  '23514',
  null,
  'an event payload that is not an object is refused'
);

select throws_ok(
  $$insert into private.account_events (account_id, kind)
    values (
      '00000000-0000-4000-8000-000000000099',
      'face_changed'
    )$$,
  '23503',
  null,
  'an event cannot name a missing account'
);

select lives_ok(
  $$insert into private.push_jobs (account_id, attempts, next_attempt_at)
    values (
      '00000000-0000-4000-8000-000000000081',
      0,
      timestamptz '2026-12-30 12:00:00+00'
    )$$,
  'an unsent push can be stored'
);

select lives_ok(
  $$insert into private.push_jobs (account_id, attempts, next_attempt_at)
    values (
      '00000000-0000-4000-8000-000000000081',
      1,
      timestamptz '2026-12-30 13:00:00+00'
    )$$,
  'a second unsent push for one account is accepted as a merge'
);

select is(
  (
    select count(*)::bigint
    from private.push_jobs
    where account_id = '00000000-0000-4000-8000-000000000081'
      and sent_at is null
  ),
  1::bigint,
  'a second unsent push for one account merges into the first'
);

select is(
  (
    select attempts
    from private.push_jobs
    where account_id = '00000000-0000-4000-8000-000000000081'
      and sent_at is null
  ),
  0::smallint,
  'the merged unsent push keeps the first row'
);

select lives_ok(
  $$update private.push_jobs
    set sent_at = now()
    where account_id = '00000000-0000-4000-8000-000000000081'
      and sent_at is null$$,
  'an unsent push can be marked sent'
);

select lives_ok(
  $$insert into private.push_jobs (account_id)
    values ('00000000-0000-4000-8000-000000000081')$$,
  'a new unsent push is allowed after the previous one was sent'
);

select is(
  (
    select count(*)::bigint
    from private.push_jobs
    where account_id = '00000000-0000-4000-8000-000000000081'
  ),
  2::bigint,
  'a sent push and a later unsent push can both exist'
);

select throws_ok(
  $$insert into private.push_jobs (account_id, attempts)
    values (
      '00000000-0000-4000-8000-000000000082',
      6
    )$$,
  '23514',
  null,
  'a push with more than 5 attempts is refused'
);

select throws_ok(
  $$insert into private.push_jobs (account_id, attempts)
    values (
      '00000000-0000-4000-8000-000000000082',
      -1
    )$$,
  '23514',
  null,
  'a push with negative attempts is refused'
);

select lives_ok(
  $$insert into private.push_jobs (account_id)
    values ('00000000-0000-4000-8000-000000000082')$$,
  'another account can have its own unsent push'
);

select lives_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, chat_id, source, reason, evidence, status
    ) values (
      '00000000-0000-4000-8000-0000000000f8',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      '00000000-0000-4000-8000-0000000000c8',
      'message',
      'picked-by-reporter',
      '[{"text":"hello","type":"text"}]'::jsonb,
      'open'
    )$$,
  'a report can store a reason the plan does not list'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000f9',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'chat',
      'picked-by-reporter',
      'open'
    )$$,
  '23514',
  null,
  'an unknown report source is refused'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000fa',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      'done'
    )$$,
  '23514',
  null,
  'an unknown report status is refused'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, evidence, status
    ) values (
      '00000000-0000-4000-8000-0000000000fb',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'group',
      'picked-by-reporter',
      '{"text":"hello"}'::jsonb,
      'reviewing'
    )$$,
  '23514',
  null,
  'report evidence that is not an array is refused'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, evidence, status, closed_at
    ) values (
      '00000000-0000-4000-8000-0000000000fc',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'request',
      'picked-by-reporter',
      (
        select jsonb_agg(jsonb_build_object('n', g))
        from generate_series(1, 21) as g
      ),
      'closed',
      now()
    )$$,
  '23514',
  null,
  'report evidence with more than 20 items is refused'
);

select lives_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, evidence, status
    ) values (
      '00000000-0000-4000-8000-0000000000fd',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      (
        select jsonb_agg(jsonb_build_object('n', g))
        from generate_series(1, 20) as g
      ),
      'reviewing'
    )$$,
  'a profile report can store 20 evidence items and no chat'
);

select throws_ok(
  $$insert into private.reports (
      id, reported_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000e1',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      'open'
    )$$,
  '23514',
  null,
  'a new report needs a reporter'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000e2',
      '00000000-0000-4000-8000-000000000081',
      'profile',
      'picked-by-reporter',
      'open'
    )$$,
  '23514',
  null,
  'a new report needs a reported account'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000e3',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      '',
      'open'
    )$$,
  '23514',
  null,
  'an empty report reason is refused'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status
    ) values (
      '00000000-0000-4000-8000-0000000000e4',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      'closed'
    )$$,
  '23514',
  null,
  'a closed report needs closed_at'
);

select throws_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status, closed_at
    ) values (
      '00000000-0000-4000-8000-0000000000e5',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      'open',
      now()
    )$$,
  '23514',
  null,
  'an open report cannot have closed_at'
);

select lives_ok(
  $$insert into private.reports (
      id, reporter_id, reported_id, source, reason, status, closed_at
    ) values (
      '00000000-0000-4000-8000-0000000000e6',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000082',
      'profile',
      'picked-by-reporter',
      'closed',
      now()
    )$$,
  'a closed report with closed_at is accepted'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-0000000000c8',
      '00000000-0000-4000-8000-000000000071',
      'image',
      1,
      0,
      '\x31',
      '00000000-0000-4000-8000-0000000000ae'
    )$$,
  '23503',
  null,
  'a message cannot name a missing media object'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000b2',
      '00000000-0000-4000-8000-0000000000c8',
      '00000000-0000-4000-8000-000000000071',
      'image',
      1,
      0,
      '\x32',
      '00000000-0000-4000-8000-0000000000a2'
    )$$,
  'a message can name an existing media object'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, media_id, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000aa',
      '00000000-0000-4000-8000-000000000082',
      '00000000-0000-4000-8000-0000000000c8',
      '00000000-0000-4000-8000-000000000071',
      '00000000-0000-4000-8000-0000000000ae',
      1
    )$$,
  '23503',
  null,
  'a resend request cannot name a missing media object'
);

select throws_ok(
  $$delete from private.media_objects
    where id = '00000000-0000-4000-8000-0000000000a2'$$,
  '23503',
  null,
  'a media object cannot be deleted while a message names it'
);

insert into private.chats (
  id, kind, crypto_group_id, current_epoch
) values (
  '00000000-0000-4000-8000-0000000000c9',
  'group',
  '\x22',
  0
);

insert into private.media_objects (
  id, uploader_id, chat_id, label, storage_path, size_bytes, status
) values (
  '00000000-0000-4000-8000-0000000000ac',
  '00000000-0000-4000-8000-000000000081',
  '00000000-0000-4000-8000-0000000000c9',
  'image',
  'group-image',
  1000,
  'attached'
);

insert into private.media_grants (
  media_id, recipient_id, state
) values (
  '00000000-0000-4000-8000-0000000000ac',
  '00000000-0000-4000-8000-000000000082',
  'waiting'
);

select lives_ok(
  $$delete from private.accounts
    where id = '00000000-0000-4000-8000-000000000081'$$,
  'the uploader account of a group file can be deleted'
);

select ok(
  exists (
    select 1
    from private.media_objects
    where id = '00000000-0000-4000-8000-0000000000ac'
      and uploader_id is null
  )
  and exists (
    select 1
    from private.media_grants
    where media_id = '00000000-0000-4000-8000-0000000000ac'
      and recipient_id = '00000000-0000-4000-8000-000000000082'
  ),
  'deleting the uploader keeps the file and the other recipient''s grant'
);

select ok(
  exists (
    select 1
    from private.reports
    where id = '00000000-0000-4000-8000-0000000000f8'
      and reporter_id is null
      and reported_id = '00000000-0000-4000-8000-000000000082'
  ),
  'deleting the reporter keeps the open report'
);

select ok(
  exists (
    select 1
    from pg_constraint
    where conname = 'messages_media_id_fkey'
  )
  and exists (
    select 1
    from pg_constraint
    where conname = 'resend_requests_media_id_fkey'
  ),
  'messages and resend requests reference media_objects'
);

select ok(
  exists (
    select 1
    from pg_indexes
    where schemaname = 'private'
      and tablename = 'push_jobs'
      and indexname = 'push_jobs_one_unsent_per_account'
      and indexdef like '%UNIQUE%'
      and indexdef like '%(account_id)%'
      and indexdef like '%sent_at IS NULL%'
  ),
  'one unsent push per account is enforced by a partial unique index'
);

select ok(
  (
    select bool_and(has_index)
    from (
      select exists (
        select 1
        from pg_index i
        join pg_class t on t.oid = i.indrelid
        join pg_namespace n on n.oid = t.relnamespace
        join pg_attribute a on a.attrelid = t.oid and a.attnum = i.indkey[0]
        where n.nspname = 'private'
          and t.relname = fk.table_name
          and a.attname = fk.column_name
      ) as has_index
      from (
        values
          ('media_objects', 'uploader_id'),
          ('media_objects', 'chat_id'),
          ('media_grants', 'media_id'),
          ('media_grants', 'recipient_id'),
          ('account_events', 'account_id'),
          ('push_jobs', 'account_id'),
          ('reports', 'reporter_id'),
          ('reports', 'reported_id'),
          ('reports', 'chat_id'),
          ('messages', 'media_id'),
          ('resend_requests', 'media_id')
      ) as fk(table_name, column_name)
    ) as indexed
  ),
  'every media, event, push and report foreign key has an index'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in (
        'media_objects',
        'media_grants',
        'account_events',
        'push_jobs',
        'reports'
      )
  ),
  true,
  'row level security is enabled on the media, event, push and report tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'media, event, push and report tables have no row level security policies'
);

select ok(
  not has_table_privilege('authenticated', 'private.media_objects', 'SELECT')
    and not has_table_privilege('authenticated', 'private.media_grants', 'SELECT')
    and not has_table_privilege('authenticated', 'private.account_events', 'SELECT')
    and not has_table_privilege('authenticated', 'private.push_jobs', 'SELECT')
    and not has_table_privilege('authenticated', 'private.reports', 'SELECT'),
  'a signed-in user cannot read the media, event, push and report tables'
);

select is(
  (
    select count(*)::bigint
    from storage.buckets
    where id in ('media', 'avatars')
      and public = false
  ),
  2::bigint,
  'the media and avatars buckets exist and are private'
);

select * from finish();
rollback;
