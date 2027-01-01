begin;

\ir harness.psql

select plan(69);

create function tests.sign_in(p_user uuid)
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', p_user::text, true);
  perform set_config('request.jwt.claim.role', 'authenticated', true);
  perform set_config(
    'request.jwt.claims',
    json_build_object(
      'sub', p_user::text,
      'role', 'authenticated',
      'aud', 'authenticated'
    )::text,
    true
  );
end;
$$;

create function tests.sign_out()
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', '', true);
  perform set_config('request.jwt.claim.role', '', true);
  perform set_config('request.jwt.claims', '', true);
end;
$$;

-- Circle c<n>.
create function tests.circle(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000cc' || lpad(p_n::text, 2, '0'))::uuid;
$$;

-- The active phone of user d00<n>.
create function tests.device(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000df0' || p_n)::uuid;
$$;

create function tests.create_plain(
  p_device uuid,
  p_circle uuid,
  p_data bytea default '\x01',
  p_bio text default null,
  p_allow_voice boolean default true
)
returns void
language sql
set search_path = ''
as $$
  select public.create_circle(
    p_device, p_circle, p_data, p_bio,
    false, false, false, false, false, false,
    p_allow_voice, true, true
  );
$$;

create function tests.update_plain(
  p_device uuid,
  p_circle uuid,
  p_data bytea default '\x02',
  p_bio text default null
)
returns void
language sql
set search_path = ''
as $$
  select public.update_circle(
    p_device, p_circle, p_data, p_bio,
    true, true, true, true, true, true,
    false, false, false
  );
$$;

create function tests.main_of(p_user uuid)
returns text
language sql
set search_path = ''
as $$
  select coalesce(string_agg(id::text, ',' order by id), '')
  from private.circles
  where account_id = p_user and is_main;
$$;

create function tests.data_of(p_circle uuid)
returns bytea
language sql
set search_path = ''
as $$
  select private_data from private.circles where id = p_circle;
$$;

-- A real request commits after the elevated function has returned, so deferred
-- checks run as the signed-in role. This runs one call the same way.
create function tests.commit_as_signed_in(p_call text)
returns void
language plpgsql
set search_path = ''
as $$
begin
  execute 'set local role authenticated';
  execute p_call;
  execute 'set constraints all immediate';
  execute 'set constraints all deferred';
  execute 'reset role';
end;
$$;

do $$
declare
  i integer;
begin
  -- d001 owns the circles. d002 is another user. d003 is suspended.
  for i in 1..4 loop
    perform tests.create_signed_in_user(
      ('00000000-0000-4000-8000-00000000d00' || i)::uuid,
      'circles' || i || '@example.com'
    );
  end loop;
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
)
select
  ('00000000-0000-4000-8000-00000000d00' || i)::uuid,
  'circle_user_' || i,
  'Circle User',
  'Africa/Cairo',
  '\x01',
  case when i = 3 then 'suspended' else 'active' end
from generate_series(1, 4) as i;

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
)
select
  tests.device(i),
  ('00000000-0000-4000-8000-00000000d00' || i)::uuid,
  'android',
  '1.0.0',
  'active',
  '\x01'
from generate_series(1, 4) as i;

-- d001's waiting phone.
insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
) values (
  '00000000-0000-4000-8000-00000000df09',
  '00000000-0000-4000-8000-00000000d001',
  'android', '1.0.0', 'waiting', '\x02'
);

-- The functions.

select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname in (
        'create_circle', 'update_circle', 'reorder_circles',
        'delete_circle', 'set_main_circle'
      )
      and p.prosecdef
      and p.proconfig @> array['search_path=""']
  ),
  5::bigint,
  'the private circle functions are elevated with an empty search path'
);
select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'public'
      and p.proname in (
        'create_circle', 'update_circle', 'reorder_circles',
        'delete_circle', 'set_main_circle'
      )
      and has_function_privilege('authenticated', p.oid, 'EXECUTE')
      and not has_function_privilege('anon', p.oid, 'EXECUTE')
      and not has_function_privilege('service_role', p.oid, 'EXECUTE')
  ),
  5::bigint,
  'only signed-in users may run the circle functions'
);

-- The server has no place for a readable name.
select columns_are(
  'private',
  'circles',
  array[
    'id', 'account_id', 'is_main', 'private_data', 'bio', 'photo_path',
    'photo_public', 'show_phone', 'show_last_seen', 'show_typing',
    'show_read_receipts', 'show_hold_until', 'allow_voice', 'allow_image',
    'allow_file', 'created_at', 'updated_at'
  ],
  'circles has no name, colour, icon or order column'
);

-- Who may call.

select tests.sign_out();

select throws_ok(
  $$select tests.create_plain(tests.device(1), tests.circle(1))$$,
  'P0001', 'not_signed_in',
  'creating with no sign-in is refused'
);
select throws_ok(
  $$select tests.update_plain(tests.device(1), tests.circle(1))$$,
  'P0001', 'not_signed_in',
  'editing with no sign-in is refused'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1), array[tests.circle(1)], array['\x01'::bytea])$$,
  'P0001', 'not_signed_in',
  'reordering with no sign-in is refused'
);
select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(1))$$,
  'P0001', 'not_signed_in',
  'deleting with no sign-in is refused'
);
select throws_ok(
  $$select public.set_main_circle(tests.device(1), tests.circle(1))$$,
  'P0001', 'not_signed_in',
  'choosing the main circle with no sign-in is refused'
);

select tests.sign_in('00000000-0000-4000-8000-00000000d001');

select throws_ok(
  $$select tests.create_plain(
      '00000000-0000-4000-8000-00000000df09', tests.circle(1))$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot create'
);
select throws_ok(
  $$select tests.update_plain(
      '00000000-0000-4000-8000-00000000df09', tests.circle(1))$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot edit'
);
select throws_ok(
  $$select public.reorder_circles(
      '00000000-0000-4000-8000-00000000df09',
      array[tests.circle(1)], array['\x01'::bytea])$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot reorder'
);
select throws_ok(
  $$select public.delete_circle(
      '00000000-0000-4000-8000-00000000df09', tests.circle(1))$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot delete'
);
select throws_ok(
  $$select public.set_main_circle(
      '00000000-0000-4000-8000-00000000df09', tests.circle(1))$$,
  'P0001', 'device_not_active',
  'a waiting phone cannot choose the main circle'
);
select throws_ok(
  $$select tests.create_plain(tests.device(2), tests.circle(1))$$,
  'P0001', 'device_not_active',
  'another user''s phone cannot be used'
);

select tests.sign_in('00000000-0000-4000-8000-00000000d003');

select throws_ok(
  $$select tests.create_plain(tests.device(3), tests.circle(1))$$,
  'P0001', 'account_not_active',
  'a suspended account cannot create'
);

select tests.sign_in('00000000-0000-4000-8000-00000000d001');

-- Create.

select lives_ok(
  $$select tests.create_plain(
      tests.device(1), tests.circle(1), '\xc1', 'At home')$$,
  'an active phone creates a circle'
);
select lives_ok(
  $$select tests.create_plain(
      tests.device(1), tests.circle(2), '\xc2', '', false)$$,
  'and a second one'
);
select is(
  tests.main_of('00000000-0000-4000-8000-00000000d001'),
  tests.circle(1)::text,
  'the first circle is the main one, and the second is not'
);
select is(
  (
    select row(account_id, private_data, bio, photo_path, photo_public,
               show_phone, allow_voice, allow_image, allow_file)::text
    from private.circles where id = tests.circle(1)
  ),
  row(
    '00000000-0000-4000-8000-00000000d001'::uuid, '\xc1'::bytea,
    'At home'::text, null::text, false, false, true, true, true
  )::text,
  'what was sent is stored'
);
select is(
  (
    select row(bio, allow_voice)::text
    from private.circles where id = tests.circle(2)
  ),
  row(null::text, false)::text,
  'an empty bio is stored as no bio'
);
select is(
  (
    select effective_mode from private.circle_modes
    where circle_id = tests.circle(2)
  ),
  'available',
  'a new circle starts on Available'
);
select lives_ok(
  $$select tests.create_plain(tests.device(1), tests.circle(2), '\xff')$$,
  'creating the same circle again succeeds, so a lost reply can be retried'
);
select is(
  tests.data_of(tests.circle(2)),
  '\xc2'::bytea,
  'and changes nothing'
);

select throws_ok(
  $$select tests.create_plain(tests.device(1), null)$$,
  'P0001', 'invalid_circle',
  'a circle without an ID is refused'
);
select throws_ok(
  $$select tests.create_plain(tests.device(1), tests.circle(9), null)$$,
  'P0001', 'invalid_circle',
  'a circle without private data is refused'
);
select throws_ok(
  $$select tests.create_plain(tests.device(1), tests.circle(9), '\x')$$,
  'P0001', 'invalid_circle',
  'empty private data is refused'
);
select throws_ok(
  $$select tests.create_plain(
      tests.device(1), tests.circle(9), decode(repeat('00', 4097), 'hex'))$$,
  'P0001', 'invalid_circle',
  'oversized private data is refused'
);
select throws_ok(
  $$select tests.create_plain(
      tests.device(1), tests.circle(9), '\x01', repeat('a', 201))$$,
  'P0001', 'invalid_circle',
  'a bio over 200 characters is refused'
);
select throws_ok(
  $$select tests.create_plain(
      tests.device(1), tests.circle(9), '\x01', null, null)$$,
  'P0001', 'invalid_circle',
  'a missing switch is refused'
);

select tests.sign_in('00000000-0000-4000-8000-00000000d002');

select throws_ok(
  $$select tests.create_plain(tests.device(2), tests.circle(1), '\xee')$$,
  'P0001', 'invalid_circle',
  'another user''s circle ID cannot be taken'
);
select lives_ok(
  $$select tests.create_plain(tests.device(2), tests.circle(3), '\xc3')$$,
  'the other user creates a circle of their own'
);

-- Edit.

select throws_ok(
  $$select tests.update_plain(tests.device(2), tests.circle(1), '\xee')$$,
  'P0001', 'unknown_circle',
  'another user''s circle cannot be edited'
);

select tests.sign_in('00000000-0000-4000-8000-00000000d001');

select lives_ok(
  $$select tests.update_plain(
      tests.device(1), tests.circle(2), '\xd2', 'New bio')$$,
  'a circle can be edited'
);
select is(
  (
    select row(private_data, bio, is_main, photo_path, photo_public,
               show_phone, show_last_seen, show_typing, show_read_receipts,
               show_hold_until, allow_voice, allow_image, allow_file)::text
    from private.circles where id = tests.circle(2)
  ),
  row(
    '\xd2'::bytea, 'New bio'::text, false, null::text, true,
    true, true, true, true,
    true, false, false, false
  )::text,
  'the edit is stored, and does not change which circle is main'
);
select throws_ok(
  $$select tests.update_plain(tests.device(1), tests.circle(9))$$,
  'P0001', 'unknown_circle',
  'a circle that does not exist cannot be edited'
);
select throws_ok(
  $$select tests.update_plain(
      tests.device(1), tests.circle(2), '\xd2', repeat('a', 201))$$,
  'P0001', 'invalid_circle',
  'an edit with a long bio is refused'
);
select is(
  tests.data_of(tests.circle(1)),
  '\xc1'::bytea,
  'the other user''s tries changed nothing'
);

-- Reorder.

select lives_ok(
  $$select public.reorder_circles(
      tests.device(1),
      array[tests.circle(2), tests.circle(1)],
      array['\xe2'::bytea, '\xe1'::bytea])$$,
  'circles can be reordered'
);
select is(
  array[tests.data_of(tests.circle(1)), tests.data_of(tests.circle(2))],
  array['\xe1'::bytea, '\xe2'::bytea],
  'each circle got its own new data'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1),
      array[tests.circle(1), tests.circle(3)],
      array['\xf1'::bytea, '\xf3'::bytea])$$,
  'P0001', 'unknown_circle',
  'a reorder with another user''s circle is refused'
);
select is(
  array[tests.data_of(tests.circle(1)), tests.data_of(tests.circle(3))],
  array['\xe1'::bytea, '\xc3'::bytea],
  'and changes nothing'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1),
      array[tests.circle(1), tests.circle(1)],
      array['\xf1'::bytea, '\xf2'::bytea])$$,
  'P0001', 'invalid_circle',
  'the same circle twice is refused'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1),
      array[tests.circle(1), tests.circle(2)],
      array['\xf1'::bytea])$$,
  'P0001', 'invalid_circle',
  'lists of different lengths are refused'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1), '{}'::uuid[], '{}'::bytea[])$$,
  'P0001', 'invalid_circle',
  'an empty reorder is refused'
);
select throws_ok(
  $$select public.reorder_circles(
      tests.device(1), array[tests.circle(1)], array[null]::bytea[])$$,
  'P0001', 'invalid_circle',
  'a reorder without data is refused'
);

-- Choose main.

select throws_ok(
  $$select public.set_main_circle(tests.device(1), tests.circle(3))$$,
  'P0001', 'unknown_circle',
  'another user''s circle cannot be made main'
);
select throws_ok(
  $$select public.set_main_circle(tests.device(1), null)$$,
  'P0001', 'unknown_circle',
  'no circle cannot be made main'
);
select is(
  tests.main_of('00000000-0000-4000-8000-00000000d001'),
  tests.circle(1)::text,
  'the refused tries left the main circle alone'
);
select lives_ok(
  $$select public.set_main_circle(tests.device(1), tests.circle(2))$$,
  'another circle can be made main'
);
select is(
  tests.main_of('00000000-0000-4000-8000-00000000d001'),
  tests.circle(2)::text,
  'exactly that one is main'
);
select lives_ok(
  $$select public.set_main_circle(tests.device(1), tests.circle(2))$$,
  'choosing the main circle again succeeds'
);
select is(
  tests.main_of('00000000-0000-4000-8000-00000000d002'),
  tests.circle(3)::text,
  'the other user''s main circle is untouched'
);

-- Delete.

select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(2))$$,
  'P0001', 'circle_is_main',
  'the main circle cannot be deleted'
);
select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(3))$$,
  'P0001', 'unknown_circle',
  'another user''s circle cannot be deleted'
);
select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(9))$$,
  'P0001', 'unknown_circle',
  'a circle that does not exist cannot be deleted'
);

-- A contact in circle 1.
insert into private.contacts (owner_id, contact_id, circle_id)
values (
  '00000000-0000-4000-8000-00000000d001',
  '00000000-0000-4000-8000-00000000d002',
  tests.circle(1)
);

select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(1))$$,
  'P0001', 'circle_in_use',
  'a circle with a contact cannot be deleted'
);

update private.contacts
set circle_id = tests.circle(2)
where owner_id = '00000000-0000-4000-8000-00000000d001';

-- A group filed under circle 1.
insert into private.chats (id, kind, crypto_group_id, current_epoch)
values ('00000000-0000-4000-8000-00000000ca01', 'group', '\xca01', 0);

insert into private.chat_members (
  chat_id, member_tag, account_id, role, circle_id, state
) values (
  '00000000-0000-4000-8000-00000000ca01',
  '00000000-0000-4000-8000-00000000ab01',
  '00000000-0000-4000-8000-00000000d001',
  'admin',
  tests.circle(1),
  'active'
);

select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(1))$$,
  'P0001', 'circle_in_use',
  'a circle with a group cannot be deleted'
);

update private.chat_members
set circle_id = tests.circle(2)
where chat_id = '00000000-0000-4000-8000-00000000ca01';

-- Circle 1 has Catch-up on, and an invite link. Neither counts as use.
insert into private.catch_up_times (
  id, circle_id, account_id, days, release_at
) values (
  '00000000-0000-4000-8000-00000000ac01',
  tests.circle(1),
  '00000000-0000-4000-8000-00000000d001',
  127,
  '18:00'
);

update private.circle_modes
set override_mode = 'catch_up'
where circle_id = tests.circle(1);

insert into private.invite_links (
  id, owner_id, circle_id, token_hash, expires_at
) values (
  '00000000-0000-4000-8000-00000000a101',
  '00000000-0000-4000-8000-00000000d001',
  tests.circle(1),
  '\xa101',
  now() + interval '7 days'
);

select lives_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(1))$$,
  'an unused circle is deleted'
);
select is(
  (
    select
      (select count(*) from private.circles where id = tests.circle(1))
      + (select count(*) from private.circle_modes
         where circle_id = tests.circle(1))
      + (select count(*) from private.catch_up_times
         where circle_id = tests.circle(1))
      + (select count(*) from private.invite_links
         where circle_id = tests.circle(1))
  ),
  0::bigint,
  'with its mode, release times and invite links'
);
select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(1))$$,
  'P0001', 'unknown_circle',
  'deleting it again says it is not there'
);
select is(
  tests.main_of('00000000-0000-4000-8000-00000000d001'),
  tests.circle(2)::text,
  'the main circle is still the main circle'
);

-- The only circle is the main one, so one always remains.
select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(2))$$,
  'P0001', 'circle_is_main',
  'the last circle cannot be deleted'
);

-- As a real request does. d004 has no circle yet.

select tests.sign_in('00000000-0000-4000-8000-00000000d004');

select lives_ok(
  $$select tests.commit_as_signed_in($call$
      select public.create_circle(
        '00000000-0000-4000-8000-00000000df04',
        '00000000-0000-4000-8000-00000000cc04',
        '\x01', null, false, false, false, false, false, false,
        true, true, true
      ), public.create_circle(
        '00000000-0000-4000-8000-00000000df04',
        '00000000-0000-4000-8000-00000000cc05',
        '\x01', null, false, false, false, false, false, false,
        true, true, true
      )
    $call$)$$,
  'creating circles commits'
);
select lives_ok(
  $$select tests.commit_as_signed_in($call$
      select public.update_circle(
        '00000000-0000-4000-8000-00000000df04',
        '00000000-0000-4000-8000-00000000cc05',
        '\x02', null, true, true, true, true, true, true,
        false, false, false
      )
    $call$)$$,
  'editing a circle commits'
);
select lives_ok(
  $$select tests.commit_as_signed_in($call$
      select public.reorder_circles(
        '00000000-0000-4000-8000-00000000df04',
        array['00000000-0000-4000-8000-00000000cc05']::uuid[],
        array['\x03']::bytea[]
      )
    $call$)$$,
  'reordering commits'
);
select lives_ok(
  $$select tests.commit_as_signed_in($call$
      select public.set_main_circle(
        '00000000-0000-4000-8000-00000000df04',
        '00000000-0000-4000-8000-00000000cc05'
      )
    $call$)$$,
  'choosing the main circle commits'
);
select lives_ok(
  $$select tests.commit_as_signed_in($call$
      select public.delete_circle(
        '00000000-0000-4000-8000-00000000df04',
        '00000000-0000-4000-8000-00000000cc04'
      )
    $call$)$$,
  'deleting a circle commits'
);

-- The deferred check for one main circle holds for everything above.
select lives_ok(
  'set constraints all immediate',
  'every account with circles has a main circle'
);

select tests.assert_signed_in_user_cannot_read_private(
  '00000000-0000-4000-8000-00000000d001'
);
select pass('a signed-in user still cannot read the private tables');

select * from finish();

rollback;
