begin;

\ir harness.psql

select plan(27);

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

-- Account n, its active phone, circle n and chat n.
create function tests.account(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000e0' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.device(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000e1' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.circle(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000e2' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.chat(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000e3' || lpad(p_n::text, 2, '0'))::uuid;
$$;

-- Where account 1's row in a chat is filed, and its release position.
create function tests.membership(p_chat integer)
returns text
language sql
set search_path = ''
as $$
  select coalesce(circle_id::text, '-') || ' '
    || coalesce(release_generation::text, '-') || ' '
    || coalesce(release_epoch::text, '-')
  from private.chat_members
  where chat_id = tests.chat(p_chat) and account_id = tests.account(1);
$$;

create function tests.contacts_in(p_circle integer)
returns bigint
language sql
set search_path = ''
as $$
  select count(*) from private.contacts where circle_id = tests.circle(p_circle);
$$;

do $$
declare
  i integer;
begin
  for i in 1..3 loop
    perform tests.create_signed_in_user(
      tests.account(i), 'move' || i || '@example.com'
    );
  end loop;
end;
$$;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
)
select tests.account(i), 'move_user_' || i, 'Move User', 'Africa/Cairo',
  '\x01', 'active'
from generate_series(1, 3) as i;

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
)
select tests.device(i), tests.account(i), 'android', '1.0.0', 'active', '\x01'
from generate_series(1, 3) as i;

-- Account 1 has circles 1 (main) to 6. Account 2 has circle 7.
insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
)
select tests.circle(i),
  tests.account(case when i = 7 then 2 else 1 end),
  i in (1, 7), '\x10', true, true, true
from generate_series(1, 7) as i;

-- Circle 2 holds two contacts, a group, a left group and a direct chat.
insert into private.contacts (owner_id, contact_id, circle_id) values
  (tests.account(1), tests.account(2), tests.circle(2)),
  (tests.account(1), tests.account(3), tests.circle(2)),
  (tests.account(2), tests.account(1), tests.circle(7));

insert into private.chats (
  id, kind, direct_low, direct_high, crypto_group_id, current_epoch
) values
  (tests.chat(1), 'group', null, null, '\x01', 0),
  (tests.chat(2), 'group', null, null, '\x02', 0),
  (tests.chat(3), 'direct', tests.account(1), tests.account(2), '\x03', 0),
  (tests.chat(4), 'group', null, null, '\x04', 0);

insert into private.chat_members (
  chat_id, member_tag, account_id, role, circle_id, state,
  release_generation, release_epoch, left_at
) values
  (tests.chat(1), gen_random_uuid(), tests.account(1), 'member',
    tests.circle(2), 'active', 1, 5, null),
  (tests.chat(1), gen_random_uuid(), tests.account(2), 'admin',
    tests.circle(7), 'active', 1, 5, null),
  (tests.chat(2), gen_random_uuid(), tests.account(1), 'member',
    tests.circle(2), 'active', null, null, now()),
  (tests.chat(3), gen_random_uuid(), tests.account(1), 'member',
    null, 'active', 1, 7, null),
  -- Circle 3 holds only a group that was left.
  (tests.chat(4), gen_random_uuid(), tests.account(1), 'member',
    tests.circle(3), 'active', 1, 2, now());

select ok(
  has_function_privilege(
    'authenticated', 'public.delete_circle(uuid,uuid,uuid)', 'EXECUTE')
  and not has_function_privilege(
    'anon', 'public.delete_circle(uuid,uuid,uuid)', 'EXECUTE')
  and not has_function_privilege(
    'service_role', 'public.delete_circle(uuid,uuid,uuid)', 'EXECUTE'),
  'only signed-in users may run delete_circle'
);
select ok(
  not has_function_privilege(
    'authenticated', 'private.delete_circle(uuid,uuid,uuid)', 'EXECUTE'),
  'the elevated function is not granted'
);
select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname in ('public', 'private') and p.proname = 'delete_circle'
  ),
  2::bigint,
  'the two-argument functions are gone'
);

select tests.sign_in(tests.account(1));

select throws_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(2))$$,
  'P0001', 'circle_in_use',
  'a circle with people is not deleted without somewhere to move them'
);
select is(
  tests.membership(2),
  tests.circle(2)::text || ' - -',
  'and nothing is moved'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(2), tests.circle(2))$$,
  'P0001', 'invalid_circle',
  'its people cannot move to itself'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(2), tests.circle(7))$$,
  'P0001', 'invalid_circle',
  'or to another user''s circle'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(2), tests.circle(9))$$,
  'P0001', 'invalid_circle',
  'or to one that does not exist'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(1), tests.circle(4))$$,
  'P0001', 'circle_is_main',
  'the main circle is not deleted'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(7), tests.circle(4))$$,
  'P0001', 'unknown_circle',
  'another user''s circle is not deleted'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(2), tests.circle(2), tests.circle(4))$$,
  'P0001', 'device_not_active',
  'another user''s phone cannot be used'
);

select tests.sign_in(tests.account(2));

select throws_ok(
  $$select public.delete_circle(
      tests.device(2), tests.circle(2), tests.circle(7))$$,
  'P0001', 'unknown_circle',
  'another user cannot delete or move'
);
select is(tests.contacts_in(2), 2::bigint, 'the contacts did not move');

select tests.sign_in(tests.account(1));

select lives_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(2), tests.circle(4))$$,
  'a circle is deleted with its people and groups moved'
);
select is(
  (select count(*)::bigint from private.circles where id = tests.circle(2)),
  0::bigint,
  'the circle is gone'
);
select is(tests.contacts_in(4), 2::bigint, 'the contacts moved');
select is(
  tests.membership(1),
  tests.circle(4)::text || ' - -',
  'the group moved, and its release position is cleared'
);
select is(
  tests.membership(2),
  tests.circle(4)::text || ' - -',
  'the left group moved too'
);
select is(
  tests.membership(3),
  '- - -',
  'the direct chat with a moved contact has its release position cleared'
);
select is(
  (
    select circle_id::text || ' ' || release_epoch
    from private.chat_members
    where chat_id = tests.chat(1) and account_id = tests.account(2)
  ),
  tests.circle(7)::text || ' 5',
  'another member keeps their own circle and position'
);
select is(
  (
    select circle_id from private.contacts
    where owner_id = tests.account(2)
  ),
  tests.circle(7),
  'another user''s contacts stay'
);
select throws_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(2), tests.circle(4))$$,
  'P0001', 'unknown_circle',
  'a retry finds the circle gone'
);
select lives_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(3))$$,
  'a circle with only a left group is deleted without choosing'
);
select is(
  tests.membership(4),
  tests.circle(1)::text || ' - -',
  'the left group goes to the main circle'
);
select lives_ok(
  $$select public.delete_circle(
      tests.device(1), tests.circle(5), tests.circle(6))$$,
  'an empty circle can be deleted with a target'
);
select lives_ok(
  $$select public.delete_circle(tests.device(1), tests.circle(6))$$,
  'and an empty circle without one'
);
select is(
  (
    select string_agg(id::text, ',' order by id)
    from private.circles where account_id = tests.account(1)
  ),
  tests.circle(1)::text || ',' || tests.circle(4)::text,
  'the other circles remain'
);

select * from finish();

rollback;
