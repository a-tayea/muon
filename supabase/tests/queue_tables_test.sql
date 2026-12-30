begin;

\ir harness.psql

select plan(50);

select has_table('private', 'messages', 'messages exists');
select has_table('private', 'deliveries', 'deliveries exists');
select has_table('private', 'resend_requests', 'resend_requests exists');

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000061',
    'queueone',
    'Queue One',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000062',
    'queuetwo',
    'Queue Two',
    'America/New_York',
    '\x02',
    'active'
  );

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (
    '00000000-0000-4000-8000-0000000000f1',
    '00000000-0000-4000-8000-000000000061',
    true,
    '\x10',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000f2',
    '00000000-0000-4000-8000-000000000062',
    true,
    '\x11',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000f3',
    '00000000-0000-4000-8000-000000000062',
    false,
    '\x12',
    true,
    true,
    true
  );

insert into private.chats (
  id, kind, direct_low, direct_high, crypto_group_id, current_epoch
) values (
  '00000000-0000-4000-8000-0000000000c1',
  'direct',
  '00000000-0000-4000-8000-000000000061',
  '00000000-0000-4000-8000-000000000062',
  '\x21',
  0
);

insert into private.media_objects (
  id, uploader_id, chat_id, label, storage_path, size_bytes, status
) values
  (
    '00000000-0000-4000-8000-0000000000d1',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'voice',
    'queue-voice',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d2',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'image',
    'queue-image',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d3',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'file',
    'queue-file',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d4',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'image',
    'queue-text-file',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d5',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'file',
    'queue-control-file',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d6',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'file',
    'queue-welcome-file',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d7',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'file',
    'queue-key-change-file',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d8',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'image',
    'queue-oversize-image',
    1000,
    'attached'
  ),
  (
    '00000000-0000-4000-8000-0000000000d9',
    '00000000-0000-4000-8000-000000000061',
    '00000000-0000-4000-8000-0000000000c1',
    'file',
    'queue-resend-file',
    1000,
    'attached'
  );

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      '\x31'
    )$$,
  'a text message can be stored'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      '\x32'
    )$$,
  '23505',
  null,
  'the same message ID cannot be stored twice'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000b2',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'voice',
      1,
      0,
      '\x33'
    )$$,
  '23514',
  null,
  'a voice message without a file is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000b3',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'image',
      1,
      0,
      '\x34'
    )$$,
  '23514',
  null,
  'an image message without a file is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000b4',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'file',
      1,
      0,
      '\x35'
    )$$,
  '23514',
  null,
  'a file message without a file is refused'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values
      (
        '00000000-0000-4000-8000-0000000000b5',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'voice',
        1,
        0,
        '\x36',
        '00000000-0000-4000-8000-0000000000d1'
      ),
      (
        '00000000-0000-4000-8000-0000000000b6',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'image',
        1,
        0,
        '\x37',
        '00000000-0000-4000-8000-0000000000d2'
      ),
      (
        '00000000-0000-4000-8000-0000000000b7',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'file',
        1,
        0,
        '\x38',
        '00000000-0000-4000-8000-0000000000d3'
      )$$,
  'voice, image and file messages with a file are accepted'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000b8',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      '\x39',
      '00000000-0000-4000-8000-0000000000d4'
    )$$,
  '23514',
  null,
  'a text message with a file is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000b9',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'control',
      1,
      0,
      '\x3a',
      '00000000-0000-4000-8000-0000000000d5'
    )$$,
  '23514',
  null,
  'a control message with a file is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000ba',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'welcome',
      1,
      0,
      '\x3b',
      '00000000-0000-4000-8000-0000000000d6'
    )$$,
  '23514',
  null,
  'a welcome message with a file is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000bb',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'key_change',
      1,
      0,
      '\x3c',
      '00000000-0000-4000-8000-0000000000d7'
    )$$,
  '23514',
  null,
  'a key change message with a file is refused'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values
      (
        '00000000-0000-4000-8000-0000000000bc',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'control',
        1,
        0,
        '\x3d'
      ),
      (
        '00000000-0000-4000-8000-0000000000bd',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'welcome',
        1,
        0,
        '\x3e'
      ),
      (
        '00000000-0000-4000-8000-0000000000be',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'key_change',
        1,
        0,
        '\x3f'
      )$$,
  'control labels without a file are accepted'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000bf',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'reaction',
      1,
      0,
      '\x40'
    )$$,
  '23514',
  null,
  'an unknown message label is refused'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000c2',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      decode(repeat('aa', 40000), 'hex')
    )$$,
  'a text ciphertext of 40,000 bytes is accepted'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000c3',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      decode(repeat('aa', 40001), 'hex')
    )$$,
  '23514',
  null,
  'a text ciphertext larger than 40,000 bytes is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
    ) values (
      '00000000-0000-4000-8000-0000000000c4',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'image',
      1,
      0,
      decode(repeat('aa', 40001), 'hex'),
      '00000000-0000-4000-8000-0000000000d8'
    )$$,
  '23514',
  null,
  'a media ciphertext larger than 40,000 bytes is refused'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values
      (
        '00000000-0000-4000-8000-0000000000c5',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'control',
        1,
        0,
        decode(repeat('aa', 64000), 'hex')
      ),
      (
        '00000000-0000-4000-8000-0000000000c9',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'welcome',
        1,
        0,
        decode(repeat('aa', 64000), 'hex')
      ),
      (
        '00000000-0000-4000-8000-0000000000ca',
        '00000000-0000-4000-8000-0000000000c1',
        '00000000-0000-4000-8000-000000000071',
        'key_change',
        1,
        0,
        decode(repeat('aa', 64000), 'hex')
      )$$,
  'control, welcome and key change ciphertexts of 64,000 bytes are accepted'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000c6',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'welcome',
      1,
      0,
      decode(repeat('aa', 64001), 'hex')
    )$$,
  '23514',
  null,
  'a control ciphertext larger than 64,000 bytes is refused'
);

select throws_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext
    ) values (
      '00000000-0000-4000-8000-0000000000c7',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      0,
      0,
      '\x41'
    )$$,
  '23514',
  null,
  'a message generation below 1 is refused'
);

select lives_ok(
  $$insert into private.messages (
      id, chat_id, sender_tag, label, generation, epoch, ciphertext, resend_of
    ) values (
      '00000000-0000-4000-8000-0000000000c8',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      'text',
      1,
      0,
      '\x42',
      '00000000-0000-4000-8000-0000000000aa'
    )$$,
  'a resend can name an original ID whose message row is already gone'
);

select lives_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      'content',
      now() + interval '90 days'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b1'$$,
  'a content delivery can be stored'
);

select lives_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      v.hold_class,
      now() + interval '120 days'
    from private.messages m
    cross join (values ('never_held'), ('removal')) as v(hold_class)
    where m.id in (
      '00000000-0000-4000-8000-0000000000bd',
      '00000000-0000-4000-8000-0000000000be'
    )
    and (
      (m.id = '00000000-0000-4000-8000-0000000000bd' and v.hold_class = 'never_held')
      or (m.id = '00000000-0000-4000-8000-0000000000be' and v.hold_class = 'removal')
    )$$,
  'never_held and removal deliveries can be stored'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      'held',
      now() + interval '90 days'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b5'$$,
  '23514',
  null,
  'an unknown hold class is refused'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      'content',
      now() + interval '90 days'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b1'$$,
  '23505',
  null,
  'the same recipient cannot have two deliveries for one message'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    ) values (
      '00000000-0000-4000-8000-000000000062',
      999999,
      '00000000-0000-4000-8000-0000000000c1',
      'content',
      now() + interval '90 days'
    )$$,
  '23503',
  null,
  'a delivery cannot name a missing message'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000099',
      m.seq,
      m.chat_id,
      'content',
      now() + interval '90 days'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b5'$$,
  '23503',
  null,
  'a delivery cannot name a missing recipient'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      '00000000-0000-4000-8000-0000000000cc',
      'content',
      now() + interval '90 days'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b5'$$,
  '23503',
  null,
  'a delivery cannot name a missing chat'
);

select throws_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at,
      discarded_at, discard_circle_id
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      'content',
      now() + interval '90 days',
      now(),
      '00000000-0000-4000-8000-0000000000f1'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b5'$$,
  '23503',
  null,
  'a discarded delivery cannot name another account''s circle'
);

select lives_ok(
  $$insert into private.deliveries (
      recipient_id, seq, chat_id, hold_class, expires_at,
      discarded_at, discard_circle_id
    )
    select
      '00000000-0000-4000-8000-000000000062',
      m.seq,
      m.chat_id,
      'content',
      now() + interval '90 days',
      now(),
      '00000000-0000-4000-8000-0000000000f3'
    from private.messages m
    where m.id = '00000000-0000-4000-8000-0000000000b5'$$,
  'a discarded delivery can name the recipient''s circle'
);

select throws_ok(
  $$update private.deliveries
    set discard_circle_id = '00000000-0000-4000-8000-0000000000ff'
    where recipient_id = '00000000-0000-4000-8000-000000000062'
      and discard_circle_id = '00000000-0000-4000-8000-0000000000f3'$$,
  '23503',
  null,
  'a discarded delivery cannot name a missing circle'
);

select lives_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000f3'$$,
  'a circle named by a discarded delivery can be deleted'
);

select ok(
  exists (
    select 1
    from private.deliveries d
    join private.messages m on m.seq = d.seq
    where d.recipient_id = '00000000-0000-4000-8000-000000000062'
      and m.id = '00000000-0000-4000-8000-0000000000b5'
      and d.discard_circle_id is null
  ),
  'deleting the circle keeps the delivery and sets discard_circle_id to null'
);

select lives_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000aa',
      '00000000-0000-4000-8000-000000000062',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      3
    )$$,
  'a resend request can name an original ID whose message row is gone'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000ab',
      '00000000-0000-4000-8000-000000000062',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      4
    )$$,
  '23514',
  null,
  'a resend request with more than 3 attempts is refused'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000aa',
      '00000000-0000-4000-8000-000000000062',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      1
    )$$,
  '23505',
  null,
  'the same original ID and recipient cannot have two resend requests'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000ac',
      '00000000-0000-4000-8000-000000000099',
      '00000000-0000-4000-8000-0000000000c1',
      '00000000-0000-4000-8000-000000000071',
      1
    )$$,
  '23503',
  null,
  'a resend request cannot name a missing recipient'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000ad',
      '00000000-0000-4000-8000-000000000062',
      '00000000-0000-4000-8000-0000000000cc',
      '00000000-0000-4000-8000-000000000071',
      1
    )$$,
  '23503',
  null,
  'a resend request cannot name a missing chat'
);

select lives_ok(
  $$update private.resend_requests
    set media_id = '00000000-0000-4000-8000-0000000000d9'
    where original_id = '00000000-0000-4000-8000-0000000000aa'
      and recipient_id = '00000000-0000-4000-8000-000000000062'$$,
  'a resend request can store a media ID that names a media object'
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
  'media_id foreign keys point at media_objects'
);

select ok(
  not exists (
    select 1
    from pg_constraint c
    join pg_class t on t.oid = c.conrelid
    join pg_namespace n on n.oid = t.relnamespace
    where n.nspname = 'private'
      and (
        (t.relname = 'messages' and pg_get_constraintdef(c.oid) like '%resend_of%')
        or (
          t.relname = 'resend_requests'
          and c.contype = 'f'
          and pg_get_constraintdef(c.oid) like '%original_id%'
        )
      )
  ),
  'original message IDs have no foreign key'
);

select ok(
  exists (
    select 1
    from pg_indexes
    where schemaname = 'private'
      and tablename = 'deliveries'
      and indexdef like '%(chat_id, recipient_id, seq)%'
  )
  and exists (
    select 1
    from pg_indexes
    where schemaname = 'private'
      and tablename = 'deliveries'
      and indexdef like '%(seq)%'
      and indexdef not like '%recipient_id%'
      and indexdef not like '%chat_id%'
  )
  and exists (
    select 1
    from pg_indexes
    where schemaname = 'private'
      and tablename = 'deliveries'
      and indexdef like '%(expires_at)%'
  )
  and exists (
    select 1
    from pg_indexes
    where schemaname = 'private'
      and tablename = 'deliveries'
      and indexname = 'deliveries_discard_circle_id_recipient_id_idx'
  ),
  'deliveries have the section 7 indexes'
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
          ('messages', 'chat_id'),
          ('deliveries', 'recipient_id'),
          ('deliveries', 'seq'),
          ('deliveries', 'chat_id'),
          ('deliveries', 'discard_circle_id'),
          ('resend_requests', 'recipient_id'),
          ('resend_requests', 'chat_id')
      ) as fk(table_name, column_name)
    ) as indexed
  ),
  'every queue foreign key has an index'
);

select ok(
  exists (
    select 1
    from pg_constraint
    where conname = 'deliveries_discard_circle_fkey'
      and confdeltype = 'n'
      and confdelsetcols is not null
  ),
  'discard_circle_id sets null when its circle is deleted'
);

select lives_ok(
  $$
    delete from private.messages
    where id = '00000000-0000-4000-8000-0000000000b1';
  $$,
  'a message can be deleted'
);

select is(
  (
    select count(*)::bigint
    from private.deliveries d
    where not exists (
      select 1 from private.messages m where m.seq = d.seq
    )
  ),
  0::bigint,
  'deleting a message also deletes its deliveries'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in ('messages', 'deliveries', 'resend_requests')
  ),
  true,
  'row level security is enabled on the queue tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'queue tables have no row level security policies'
);

select ok(
  not has_table_privilege('authenticated', 'private.messages', 'SELECT')
    and not has_table_privilege('authenticated', 'private.deliveries', 'SELECT')
    and not has_table_privilege('authenticated', 'private.resend_requests', 'SELECT'),
  'a signed-in user cannot read the queue tables'
);

select * from finish();
rollback;
