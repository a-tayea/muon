begin;

\ir harness.psql

select plan(30);

select has_table('private', 'contacts', 'contacts exists');
select has_table('private', 'add_requests', 'add_requests exists');
select has_table('private', 'invite_links', 'invite_links exists');
select has_table('private', 'blocks', 'blocks exists');

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000041',
    'relowner',
    'Rel Owner',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000042',
    'relpeer',
    'Rel Peer',
    'America/New_York',
    '\x02',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000043',
    'relthird',
    'Rel Third',
    'UTC',
    '\x03',
    'active'
  );

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (
    '00000000-0000-4000-8000-0000000000d1',
    '00000000-0000-4000-8000-000000000041',
    true,
    '\x10',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000d2',
    '00000000-0000-4000-8000-000000000041',
    false,
    '\x11',
    true,
    true,
    false
  ),
  (
    '00000000-0000-4000-8000-0000000000d3',
    '00000000-0000-4000-8000-000000000042',
    true,
    '\x12',
    true,
    true,
    true
  );

select lives_ok(
  $$insert into private.contacts (owner_id, contact_id, circle_id)
    values (
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      '00000000-0000-4000-8000-0000000000d1'
    )$$,
  'a contact can be filed under the owner''s circle'
);

select throws_ok(
  $$insert into private.contacts (owner_id, contact_id, circle_id)
    values (
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000043',
      '00000000-0000-4000-8000-0000000000d3'
    )$$,
  '23503',
  null,
  'a contact cannot be filed under another account''s circle'
);

select throws_ok(
  $$insert into private.contacts (owner_id, contact_id, circle_id)
    values (
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-0000000000d1'
    )$$,
  '23514',
  null,
  'an account cannot add itself as a contact'
);

select throws_ok(
  $$insert into private.contacts (owner_id, contact_id, circle_id)
    values (
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      '00000000-0000-4000-8000-0000000000d2'
    )$$,
  '23505',
  null,
  'the same owner and contact pair cannot be stored twice'
);

select throws_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000d1'$$,
  '23514',
  null,
  'the main circle still cannot be deleted'
);

select lives_ok(
  $$insert into private.contacts (owner_id, contact_id, circle_id)
    values (
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000043',
      '00000000-0000-4000-8000-0000000000d2'
    )$$,
  'a contact can be filed under a circle that is not main'
);

select throws_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000d2'$$,
  '23503',
  null,
  'a circle cannot be deleted while a contact still uses it'
);

select lives_ok(
  $$delete from private.contacts
    where owner_id = '00000000-0000-4000-8000-000000000041'
      and contact_id = '00000000-0000-4000-8000-000000000043';
    delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000d2'$$,
  'a circle can be deleted after its contacts are moved or removed'
);

select lives_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, status
    ) values (
      '00000000-0000-4000-8000-0000000000e1',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      'pending'
    )$$,
  'a pending add request is accepted'
);

select throws_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, status
    ) values (
      '00000000-0000-4000-8000-0000000000e2',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      'pending'
    )$$,
  '23505',
  null,
  'a second pending request for the same pair is refused'
);

select lives_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, status
    ) values (
      '00000000-0000-4000-8000-0000000000e3',
      '00000000-0000-4000-8000-000000000042',
      '00000000-0000-4000-8000-000000000041',
      'pending'
    )$$,
  'the reverse pending pair can exist so the second request can accept the first'
);

select throws_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, status
    ) values (
      '00000000-0000-4000-8000-0000000000e4',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000043',
      'waiting'
    )$$,
  '23514',
  null,
  'an unknown add request status is refused'
);

select lives_ok(
  $$update private.add_requests
    set status = 'declined', decided_at = now()
    where id = '00000000-0000-4000-8000-0000000000e1';
    insert into private.add_requests (
      id, from_account, to_account, status
    ) values (
      '00000000-0000-4000-8000-0000000000e5',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      'pending'
    )$$,
  'a new pending request is accepted after the previous one is decided'
);

select lives_ok(
  $$insert into private.circles (
      id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000d4',
      '00000000-0000-4000-8000-000000000041',
      false,
      '\x13',
      true,
      false,
      false
    );
    insert into private.invite_links (
      id, owner_id, circle_id, token_hash, expires_at
    ) values (
      '00000000-0000-4000-8000-0000000000f1',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-0000000000d4',
      '\x21',
      now() + interval '7 days'
    )$$,
  'an invite link can be filed under the owner''s circle'
);

select throws_ok(
  $$insert into private.invite_links (
      id, owner_id, circle_id, token_hash, expires_at
    ) values (
      '00000000-0000-4000-8000-0000000000f2',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-0000000000d3',
      '\x22',
      now() + interval '7 days'
    )$$,
  '23503',
  null,
  'an invite link cannot be filed under another account''s circle'
);

select throws_ok(
  $$insert into private.invite_links (
      id, owner_id, circle_id, token_hash, expires_at
    ) values (
      '00000000-0000-4000-8000-0000000000f3',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-0000000000d4',
      '\x21',
      now() + interval '7 days'
    )$$,
  '23505',
  null,
  'the same invite token hash cannot be stored twice'
);

select lives_ok(
  $$insert into private.blocks (
      id, blocker_id, blocked_id, shown_name
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      'Rel Peer'
    )$$,
  'a block can be stored'
);

select throws_ok(
  $$insert into private.blocks (
      id, blocker_id, blocked_id, shown_name
    ) values (
      '00000000-0000-4000-8000-0000000000b2',
      '00000000-0000-4000-8000-000000000041',
      '00000000-0000-4000-8000-000000000042',
      'Rel Peer'
    )$$,
  '23505',
  null,
  'the same blocker and blocked pair cannot be stored twice'
);

select lives_ok(
  $$insert into private.blocks (
      id, blocker_id, blocked_id, shown_name, from_chat_id
    ) values (
      '00000000-0000-4000-8000-0000000000b3',
      '00000000-0000-4000-8000-000000000042',
      '00000000-0000-4000-8000-000000000041',
      'Rel Owner',
      '00000000-0000-4000-8000-0000000000c9'
    )$$,
  'from_chat_id can be stored without a chats foreign key'
);

select ok(
  (
    select i.indisunique and pg_get_expr(i.indpred, i.indrelid) is not null
    from pg_index i
    join pg_class c on c.oid = i.indexrelid
    join pg_class t on t.oid = i.indrelid
    join pg_namespace n on n.oid = t.relnamespace
    where n.nspname = 'private'
      and t.relname = 'add_requests'
      and c.relname = 'add_requests_one_pending_pair'
  ),
  'one pending add request per pair is a partial unique index'
);

select ok(
  exists (
    select 1
    from pg_constraint
    where conname = 'add_requests_intro_chat_id_fkey'
  )
  and not exists (
    select 1
    from pg_constraint
    where conname = 'blocks_from_chat_id_fkey'
  ),
  'intro_chat_id references chats and from_chat_id stays a plain uuid'
);

select lives_ok(
  $$
    delete from private.accounts
    where id = '00000000-0000-4000-8000-000000000041';
    set constraints all immediate;
  $$,
  'deleting an account also deletes its contacts and circles'
);

select is(
  (
    select count(*)::bigint
    from private.contacts
    where owner_id = '00000000-0000-4000-8000-000000000041'
       or contact_id = '00000000-0000-4000-8000-000000000041'
  ),
  0::bigint,
  'the deleted account has no contact rows left'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in (
        'contacts',
        'add_requests',
        'invite_links',
        'blocks'
      )
  ),
  true,
  'row level security is enabled on the relationship tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'relationship tables have no row level security policies'
);

select ok(
  not has_table_privilege('authenticated', 'private.contacts', 'SELECT')
    and not has_table_privilege('authenticated', 'private.add_requests', 'SELECT')
    and not has_table_privilege('authenticated', 'private.invite_links', 'SELECT')
    and not has_table_privilege('authenticated', 'private.blocks', 'SELECT'),
  'a signed-in user cannot read the relationship tables'
);

select * from finish();
rollback;
