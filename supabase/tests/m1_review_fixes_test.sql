begin;

\ir harness.psql

select plan(16);

create function tests.add_account(p_id uuid, p_name text, p_zone text)
returns void
language sql
set search_path = ''
as $$
  insert into private.accounts (
    id, username, display_name, time_zone, identity_key, status
  ) values (p_id, p_name, p_name, p_zone, '\x01', 'active');
$$;

select throws_ok(
  format(
    'select tests.add_account(%L, %L, %L)',
    '00000000-0000-4000-8000-0000000000aa', 'zone_user', zone
  ),
  '23514',
  null,
  zone || ' is refused as an account time zone'
)
from unnest(array['Etc/GMT+3', 'Etc/GMT-2', 'GMT0', 'EST', 'Factory']) as zone;

select lives_ok(
  $$select
      tests.add_account('00000000-0000-4000-8000-0000000000a1', 'user_a', 'Africa/Cairo'),
      tests.add_account('00000000-0000-4000-8000-0000000000a2', 'user_b', 'Asia/Kuwait'),
      tests.add_account('00000000-0000-4000-8000-0000000000a3', 'user_c', 'UTC'),
      tests.add_account('00000000-0000-4000-8000-0000000000a4', 'user_d', 'GMT')$$,
  'place names, UTC and GMT are accepted'
);

insert into private.chats (id, kind, crypto_group_id, current_epoch)
values
  ('00000000-0000-4000-8000-0000000000c1', 'group', '\x01', 0),
  ('00000000-0000-4000-8000-0000000000c2', 'group', '\x02', 0);

insert into private.media_objects (
  id, uploader_id, chat_id, label, storage_path, size_bytes
) values (
  '00000000-0000-4000-8000-0000000000f1',
  '00000000-0000-4000-8000-0000000000a1',
  '00000000-0000-4000-8000-0000000000c1',
  'voice', 'media/f1', 10
);

create function tests.add_message(p_id uuid, p_chat uuid, p_label text)
returns void
language sql
set search_path = ''
as $$
  insert into private.messages (
    id, chat_id, sender_tag, label, generation, epoch, ciphertext, media_id
  ) values (
    p_id, p_chat, '00000000-0000-4000-8000-0000000000e1', p_label, 1, 0, '\x01',
    '00000000-0000-4000-8000-0000000000f1'
  );
$$;

select throws_ok(
  $$select tests.add_message(
    '00000000-0000-4000-8000-0000000000d1',
    '00000000-0000-4000-8000-0000000000c1', 'image')$$,
  '23503', null, 'an image message cannot carry a voice file'
);
select throws_ok(
  $$select tests.add_message(
    '00000000-0000-4000-8000-0000000000d1',
    '00000000-0000-4000-8000-0000000000c2', 'voice')$$,
  '23503', null, 'a message cannot carry a file from another chat'
);
select lives_ok(
  $$select tests.add_message(
    '00000000-0000-4000-8000-0000000000d1',
    '00000000-0000-4000-8000-0000000000c1', 'voice')$$,
  'a message can carry its own chat''s file'
);

create function tests.add_delivery(p_chat uuid)
returns void
language sql
set search_path = ''
as $$
  insert into private.deliveries (recipient_id, seq, chat_id, hold_class, expires_at)
  select '00000000-0000-4000-8000-0000000000a2', m.seq, p_chat, 'content', now()
  from private.messages m
  where m.id = '00000000-0000-4000-8000-0000000000d1';
$$;

select throws_ok(
  $$select tests.add_delivery('00000000-0000-4000-8000-0000000000c2')$$,
  '23503', null, 'a delivery cannot name another chat than its message'
);
select lives_ok(
  $$select tests.add_delivery('00000000-0000-4000-8000-0000000000c1')$$,
  'a delivery in its message''s chat is accepted'
);

select throws_ok(
  $$insert into private.resend_requests (
      original_id, recipient_id, chat_id, sender_tag, media_id, attempts
    ) values (
      '00000000-0000-4000-8000-0000000000d1',
      '00000000-0000-4000-8000-0000000000a2',
      '00000000-0000-4000-8000-0000000000c2',
      '00000000-0000-4000-8000-0000000000e1',
      '00000000-0000-4000-8000-0000000000f1', 1)$$,
  '23503', null, 'a resend cannot reuse a file from another chat'
);

delete from private.chats where id = '00000000-0000-4000-8000-0000000000c1';
select is(
  (select count(*)::int from private.messages)
    + (select count(*)::int from private.deliveries)
    + (select count(*)::int from private.media_objects),
  0,
  'deleting a chat still removes its messages, deliveries and files'
);

insert into private.push_jobs (account_id, attempts, next_attempt_at)
values
  ('00000000-0000-4000-8000-0000000000a1', 5, '2026-01-01T00:00:00Z'),
  ('00000000-0000-4000-8000-0000000000a2', 3, '2026-01-01T01:00:00Z');
insert into private.push_jobs (account_id, next_attempt_at)
values
  ('00000000-0000-4000-8000-0000000000a1', '2026-01-02T00:00:00Z'),
  ('00000000-0000-4000-8000-0000000000a2', '2026-01-02T00:00:00Z');

select results_eq(
  $$select attempts::int, next_attempt_at from private.push_jobs
    where account_id = '00000000-0000-4000-8000-0000000000a1'$$,
  $$values (0, '2026-01-02T00:00:00Z'::timestamptz)$$,
  'a new push restarts a job that used all 5 attempts'
);
select results_eq(
  $$select attempts::int, next_attempt_at from private.push_jobs
    where account_id = '00000000-0000-4000-8000-0000000000a2'$$,
  $$values (3, '2026-01-01T01:00:00Z'::timestamptz)$$,
  'a new push leaves a job that is still retrying alone'
);
select is(
  (select count(*)::int from private.push_jobs),
  2,
  'there is still one unsent push per account'
);

select * from finish();
rollback;
