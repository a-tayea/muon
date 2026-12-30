begin;

\ir harness.psql

select plan(58);

select has_table('private', 'chats', 'chats exists');
select has_table('private', 'group_details', 'group_details exists');
select has_table('private', 'chat_members', 'chat_members exists');
select has_table('private', 'group_invites', 'group_invites exists');
select has_table('private', 'member_changes', 'member_changes exists');
select has_table('private', 'key_change_reports', 'key_change_reports exists');

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000051',
    'chatone',
    'Chat One',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000052',
    'chattwo',
    'Chat Two',
    'America/New_York',
    '\x02',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000053',
    'chatthree',
    'Chat Three',
    'UTC',
    '\x03',
    'active'
  );

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (
    '00000000-0000-4000-8000-0000000000e1',
    '00000000-0000-4000-8000-000000000051',
    true,
    '\x10',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000e2',
    '00000000-0000-4000-8000-000000000051',
    false,
    '\x11',
    true,
    true,
    false
  ),
  (
    '00000000-0000-4000-8000-0000000000e3',
    '00000000-0000-4000-8000-000000000052',
    true,
    '\x12',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000e4',
    '00000000-0000-4000-8000-000000000053',
    true,
    '\x13',
    true,
    true,
    true
  );

select lives_ok(
  $$insert into private.chats (
      id, kind, direct_low, direct_high, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      'direct',
      '00000000-0000-4000-8000-000000000051',
      '00000000-0000-4000-8000-000000000052',
      '\x21',
      0
    )$$,
  'a direct chat for a sorted pair is accepted'
);

select throws_ok(
  $$insert into private.chats (
      id, kind, direct_low, direct_high, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a2',
      'direct',
      '00000000-0000-4000-8000-000000000051',
      '00000000-0000-4000-8000-000000000052',
      '\x22',
      0
    )$$,
  '23505',
  null,
  'two direct chats for the same sorted pair are refused'
);

select throws_ok(
  $$insert into private.chats (
      id, kind, direct_low, direct_high, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a3',
      'direct',
      '00000000-0000-4000-8000-000000000052',
      '00000000-0000-4000-8000-000000000051',
      '\x23',
      0
    )$$,
  '23514',
  null,
  'a direct chat whose pair is not in sorted order is refused'
);

select throws_ok(
  $$insert into private.chats (
      id, kind, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a4',
      'direct',
      '\x24',
      0
    )$$,
  '23514',
  null,
  'a direct chat without both accounts is refused'
);

select throws_ok(
  $$insert into private.chats (
      id, kind, direct_low, direct_high, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a5',
      'group',
      '00000000-0000-4000-8000-000000000051',
      '00000000-0000-4000-8000-000000000052',
      '\x25',
      0
    )$$,
  '23514',
  null,
  'a group chat with a direct pair is refused'
);

select throws_ok(
  $$insert into private.chats (
      id, kind, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000a6',
      'channel',
      '\x26',
      0
    )$$,
  '23514',
  null,
  'an unknown chat kind is refused'
);

select lives_ok(
  $$insert into private.chats (
      id, kind, crypto_group_id, current_epoch
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      'group',
      '\x31',
      0
    );
    insert into private.group_details (
      chat_id, name, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      'Weekend',
      true,
      true,
      false
    )$$,
  'a group chat and its details are accepted'
);

select throws_ok(
  $$insert into private.group_details (
      chat_id, name, allow_voice, allow_image, allow_file
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      'Not a group',
      true,
      true,
      true
    )$$,
  '23514',
  null,
  'group details cannot be stored for a direct chat'
);

select throws_ok(
  $$update private.group_details
    set name = ''
    where chat_id = '00000000-0000-4000-8000-0000000000b1'$$,
  '23514',
  null,
  'an empty group name is refused'
);

select throws_ok(
  $$update private.group_details
    set name = repeat('a', 61)
    where chat_id = '00000000-0000-4000-8000-0000000000b1'$$,
  '23514',
  null,
  'a group name longer than 60 characters is refused'
);

select lives_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values
      (
        '00000000-0000-4000-8000-0000000000a1',
        '00000000-0000-4000-8000-000000000071',
        '00000000-0000-4000-8000-000000000051',
        'member',
        null,
        'active'
      ),
      (
        '00000000-0000-4000-8000-0000000000a1',
        '00000000-0000-4000-8000-000000000072',
        '00000000-0000-4000-8000-000000000052',
        'member',
        null,
        'active'
      )$$,
  'direct chat members can be stored without a circle'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000073',
      '00000000-0000-4000-8000-000000000053',
      'member',
      '00000000-0000-4000-8000-0000000000e4',
      'active'
    )$$,
  '23514',
  null,
  'a direct chat member with a circle is refused'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000074',
      '00000000-0000-4000-8000-000000000051',
      'admin',
      null,
      'active'
    )$$,
  '23514',
  null,
  'a direct chat member whose role is not member is refused'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000075',
      '00000000-0000-4000-8000-000000000053',
      'member',
      null,
      'active'
    )$$,
  '23514',
  null,
  'a direct chat cannot take a member who is not one of the two accounts'
);

select lives_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000081',
      '00000000-0000-4000-8000-000000000051',
      'admin',
      '00000000-0000-4000-8000-0000000000e2',
      'active'
    )$$,
  'a group admin filed under the member''s circle is accepted'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000082',
      '00000000-0000-4000-8000-000000000052',
      'member',
      null,
      'joining'
    )$$,
  '23514',
  null,
  'a group member without a circle is refused'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000083',
      '00000000-0000-4000-8000-000000000052',
      'member',
      '00000000-0000-4000-8000-0000000000e2',
      'joining'
    )$$,
  '23503',
  null,
  'a group member cannot be filed under another account''s circle'
);

select lives_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      '00000000-0000-4000-8000-000000000052',
      'member',
      '00000000-0000-4000-8000-0000000000e3',
      'active'
    )$$,
  'a second group member can be stored'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000085',
      '00000000-0000-4000-8000-000000000053',
      'admin',
      '00000000-0000-4000-8000-0000000000e4',
      'active'
    )$$,
  '23505',
  null,
  'two active admins in one chat are refused'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000086',
      '00000000-0000-4000-8000-000000000052',
      'moderator',
      '00000000-0000-4000-8000-0000000000e3',
      'active'
    )$$,
  '23505',
  null,
  'the same account cannot be an active member of one chat twice'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000087',
      '00000000-0000-4000-8000-000000000053',
      'owner',
      '00000000-0000-4000-8000-0000000000e4',
      'active'
    )$$,
  '23514',
  null,
  'an unknown member role is refused'
);

select throws_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000088',
      '00000000-0000-4000-8000-000000000053',
      'member',
      '00000000-0000-4000-8000-0000000000e4',
      'removed'
    )$$,
  '23514',
  null,
  'an unknown member state is refused'
);

select throws_ok(
  $$update private.chat_members
    set release_generation = 1
    where chat_id = '00000000-0000-4000-8000-0000000000b1'
      and member_tag = '00000000-0000-4000-8000-000000000081'$$,
  '23514',
  null,
  'setting only one release column is refused'
);

select lives_ok(
  $$update private.chat_members
    set release_generation = 1, release_epoch = 4
    where chat_id = '00000000-0000-4000-8000-0000000000b1'
      and member_tag = '00000000-0000-4000-8000-000000000081';
    update private.chat_members
    set release_generation = null, release_epoch = null
    where chat_id = '00000000-0000-4000-8000-0000000000b1'
      and member_tag = '00000000-0000-4000-8000-000000000081'$$,
  'release columns can be set and cleared together'
);

select throws_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000e2'$$,
  '23503',
  null,
  'a circle cannot be deleted while a group uses it'
);

select lives_ok(
  $$update private.chat_members
    set left_at = now()
    where chat_id = '00000000-0000-4000-8000-0000000000b1'
      and member_tag = '00000000-0000-4000-8000-000000000081'$$,
  'a group member can leave'
);

select throws_ok(
  $$delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000e2'$$,
  '23503',
  null,
  'a circle cannot be deleted while a departed group member still uses it'
);

select lives_ok(
  $$insert into private.chat_members (
      chat_id, member_tag, account_id, role, circle_id, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000053',
      'admin',
      '00000000-0000-4000-8000-0000000000e4',
      'active'
    )$$,
  'a new admin is accepted after the previous admin has left'
);

select lives_ok(
  $$insert into private.group_invites (
      id, chat_id, inviter_tag, invitee_id, status, new_tag
    ) values (
      '00000000-0000-4000-8000-000000000091',
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000051',
      'pending',
      '00000000-0000-4000-8000-00000000008a'
    )$$,
  'a pending group invite is accepted'
);

select throws_ok(
  $$insert into private.group_invites (
      id, chat_id, inviter_tag, invitee_id, status, new_tag
    ) values (
      '00000000-0000-4000-8000-000000000092',
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000051',
      'pending',
      '00000000-0000-4000-8000-00000000008b'
    )$$,
  '23505',
  null,
  'a second pending invite for the same chat and invitee is refused'
);

select throws_ok(
  $$insert into private.group_invites (
      id, chat_id, inviter_tag, invitee_id, status, new_tag
    ) values (
      '00000000-0000-4000-8000-000000000093',
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000052',
      'waiting',
      '00000000-0000-4000-8000-00000000008c'
    )$$,
  '23514',
  null,
  'an unknown group invite status is refused'
);

select throws_ok(
  $$insert into private.group_invites (
      id, chat_id, inviter_tag, invitee_id, status, new_tag
    ) values (
      '00000000-0000-4000-8000-000000000095',
      '00000000-0000-4000-8000-0000000000a1',
      '00000000-0000-4000-8000-000000000071',
      '00000000-0000-4000-8000-000000000053',
      'pending',
      '00000000-0000-4000-8000-00000000008e'
    )$$,
  '23514',
  null,
  'a group invite cannot be stored for a direct chat'
);

select lives_ok(
  $$update private.group_invites
    set status = 'declined', decided_at = now()
    where id = '00000000-0000-4000-8000-000000000091';
    insert into private.group_invites (
      id, chat_id, inviter_tag, invitee_id, status, new_tag
    ) values (
      '00000000-0000-4000-8000-000000000094',
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000051',
      'pending',
      '00000000-0000-4000-8000-00000000008d'
    )$$,
  'a new pending invite is accepted after the previous one is decided'
);

select lives_ok(
  $$insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'remove',
      false,
      'waiting'
    )$$,
  'a waiting member change is accepted'
);

select throws_ok(
  $$insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'remove',
      false,
      'waiting'
    )$$,
  '23505',
  null,
  'a second waiting change for the same chat, tag and kind is refused'
);

select throws_ok(
  $$insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'replace',
      false,
      'waiting'
    )$$,
  '23514',
  null,
  'an unknown member change kind is refused'
);

select throws_ok(
  $$insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'add',
      false,
      'done'
    )$$,
  '23514',
  null,
  'an unknown member change state is refused'
);

select lives_ok(
  $$insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'remove',
      false,
      'failed'
    );
    insert into private.member_changes (
      chat_id, member_tag, kind, needs_approval, state
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      '00000000-0000-4000-8000-000000000084',
      'add',
      true,
      'waiting'
    )$$,
  'a failed change and a waiting change of another kind can coexist'
);

select lives_ok(
  $$insert into private.key_change_reports (
      chat_id, generation, epoch, reporter_tag, maker_tag, reason
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      1,
      0,
      '00000000-0000-4000-8000-000000000084',
      '00000000-0000-4000-8000-000000000089',
      'rejected'
    )$$,
  'a key change report can be stored'
);

select throws_ok(
  $$insert into private.key_change_reports (
      chat_id, generation, epoch, reporter_tag, maker_tag, reason
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      1,
      0,
      '00000000-0000-4000-8000-000000000084',
      '00000000-0000-4000-8000-000000000089',
      'rejected again'
    )$$,
  '23505',
  null,
  'the same reporter cannot report the same key change twice'
);

select throws_ok(
  $$insert into private.key_change_reports (
      chat_id, generation, epoch, reporter_tag, maker_tag, reason
    ) values (
      '00000000-0000-4000-8000-0000000000b1',
      1,
      1,
      '00000000-0000-4000-8000-000000000089',
      '00000000-0000-4000-8000-000000000084',
      ''
    )$$,
  '23514',
  null,
  'an empty key change report reason is refused'
);

select lives_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, intro_chat_id, status
    ) values (
      '00000000-0000-4000-8000-0000000000f1',
      '00000000-0000-4000-8000-000000000051',
      '00000000-0000-4000-8000-000000000052',
      '00000000-0000-4000-8000-0000000000a1',
      'pending'
    )$$,
  'an add request can name an existing intro chat'
);

select throws_ok(
  $$insert into private.add_requests (
      id, from_account, to_account, intro_chat_id, status
    ) values (
      '00000000-0000-4000-8000-0000000000f2',
      '00000000-0000-4000-8000-000000000052',
      '00000000-0000-4000-8000-000000000053',
      '00000000-0000-4000-8000-0000000000aa',
      'pending'
    )$$,
  '23503',
  null,
  'an add request cannot name a missing intro chat'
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
          ('chats', 'direct_low'),
          ('chats', 'direct_high'),
          ('chat_members', 'chat_id'),
          ('chat_members', 'account_id'),
          ('chat_members', 'circle_id'),
          ('group_details', 'chat_id'),
          ('group_invites', 'chat_id'),
          ('group_invites', 'invitee_id'),
          ('member_changes', 'chat_id'),
          ('key_change_reports', 'chat_id'),
          ('add_requests', 'intro_chat_id')
      ) as fk(table_name, column_name)
    ) as indexed
  ),
  'every chats and groups foreign key has an index'
);

select lives_ok(
  $$
    delete from private.chat_members
    where chat_id = '00000000-0000-4000-8000-0000000000b1'
      and account_id = '00000000-0000-4000-8000-000000000051';
    delete from private.circles
    where id = '00000000-0000-4000-8000-0000000000e2';
  $$,
  'a circle can be deleted after its group memberships are removed'
);

select lives_ok(
  $$
    delete from private.accounts
    where id = '00000000-0000-4000-8000-000000000052';
    set constraints all immediate;
  $$,
  'deleting an account still in a group also deletes its memberships and circles'
);

select is(
  (
    select count(*)::bigint
    from private.chat_members
    where account_id = '00000000-0000-4000-8000-000000000052'
  ),
  0::bigint,
  'the deleted account has no chat memberships left'
);

select is(
  (
    select count(*)::bigint
    from private.circles
    where account_id = '00000000-0000-4000-8000-000000000052'
  ),
  0::bigint,
  'the deleted account has no circles left'
);

select is(
  (
    select bool_and(c.relrowsecurity)
    from pg_class c
    join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'private'
      and c.relname in (
        'chats',
        'group_details',
        'chat_members',
        'group_invites',
        'member_changes',
        'key_change_reports'
      )
  ),
  true,
  'row level security is enabled on the chat tables'
);

select is(
  (select count(*)::bigint from pg_policies where schemaname = 'private'),
  0::bigint,
  'chat tables have no row level security policies'
);

select ok(
  not has_table_privilege('authenticated', 'private.chats', 'SELECT')
    and not has_table_privilege('authenticated', 'private.group_details', 'SELECT')
    and not has_table_privilege('authenticated', 'private.chat_members', 'SELECT')
    and not has_table_privilege('authenticated', 'private.group_invites', 'SELECT')
    and not has_table_privilege('authenticated', 'private.member_changes', 'SELECT')
    and not has_table_privilege('authenticated', 'private.key_change_reports', 'SELECT'),
  'a signed-in user cannot read the chat tables'
);

select * from finish();
rollback;
