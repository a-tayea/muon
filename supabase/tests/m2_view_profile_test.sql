begin;

\ir harness.psql

select plan(35);

-- Users: 1 the owner, 2 in the owner's Work circle, 3 a stranger, 4 blocked by
-- the owner, 5 signed in with no account, 6 another owner, 7 in a group only.
create function tests.uid(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000e00' || p_n)::uuid;
$$;

create function tests.device(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000ef0' || p_n)::uuid;
$$;

create function tests.circle(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000ec' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.tag(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000ea0' || p_n)::uuid;
$$;

create function tests.chat()
returns uuid
language sql
immutable
set search_path = ''
as $$
  select '00000000-0000-4000-8000-00000000eb01'::uuid;
$$;

create function tests.sign_in(p_n integer)
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform set_config('request.jwt.claim.sub', tests.uid(p_n)::text, true);
  perform set_config('request.jwt.claim.role', 'authenticated', true);
  perform set_config(
    'request.jwt.claims',
    json_build_object('sub', tests.uid(p_n), 'role', 'authenticated')::text,
    true
  );
end;
$$;

-- What user p_viewer is given for user p_owner.
create function tests.view(p_viewer integer, p_owner integer)
returns jsonb
language plpgsql
set search_path = ''
as $$
declare
  v_face jsonb;
  v_device uuid := tests.device(p_viewer);
  v_owner uuid := tests.uid(p_owner);
begin
  perform tests.sign_in(p_viewer);
  set local role authenticated;
  v_face := public.view_profile(v_device, v_owner);
  reset role;
  return v_face;
end;
$$;

create function tests.member(p_viewer integer, p_owner integer)
returns jsonb
language plpgsql
set search_path = ''
as $$
declare
  v_face jsonb;
  v_device uuid := tests.device(p_viewer);
  v_chat uuid := tests.chat();
  v_tag uuid := tests.tag(p_owner);
begin
  perform tests.sign_in(p_viewer);
  set local role authenticated;
  v_face := public.view_member_profile(v_device, v_chat, v_tag);
  reset role;
  return v_face;
end;
$$;

create function tests.face(
  p_username text,
  p_photo text default null,
  p_bio text default null,
  p_phone text default null,
  p_last_seen timestamptz default null
)
returns jsonb
language sql
set search_path = ''
as $$
  select jsonb_build_object(
    'username', p_username,
    'display_name', 'Owner',
    'photo_path', p_photo,
    'bio', p_bio,
    'phone', p_phone,
    'last_seen_at', p_last_seen
  );
$$;

create function tests.switches(
  p_circle integer,
  p_photo_public boolean,
  p_phone boolean,
  p_last_seen boolean
)
returns void
language sql
set search_path = ''
as $$
  update private.circles
  set photo_public = p_photo_public,
      show_phone = p_phone,
      show_last_seen = p_last_seen
  where id = tests.circle(p_circle);
$$;

select tests.create_signed_in_user(tests.uid(n), 'view' || n || '@example.com')
from generate_series(1, 7) as n;

insert into private.accounts (
  id, username, display_name, phone, last_seen_at, time_zone, identity_key,
  status
)
select tests.uid(n), 'view_' || n,
  case when n = 1 then 'Owner' else 'View ' || n end,
  case when n = 1 then '+20100' end,
  case when n = 1 then timestamptz '2027-01-01 10:00+00' end,
  'Africa/Cairo', '\x01', 'active'
from unnest(array[1, 2, 3, 4, 6, 7]) as n;

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
)
select tests.device(n), tests.uid(n), 'android', '1.0.0', 'active', '\x01'
from unnest(array[1, 2, 3, 4, 6, 7]) as n;

-- Circle 1 is the owner's main circle, circle 2 is Work. Every other account
-- has one circle with its own number.
insert into private.circles (
  id, account_id, is_main, private_data, bio, photo_path,
  allow_voice, allow_image, allow_file
) values
  (tests.circle(1), tests.uid(1), true, '\x01', 'Main bio', 'main.jpg',
    true, true, true),
  (tests.circle(2), tests.uid(1), false, '\x01', 'Work bio', 'work.jpg',
    true, true, true);

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
)
select tests.circle(n + 10), tests.uid(n), true, '\x01', true, true, true
from unnest(array[2, 3, 4, 6, 7]) as n;

insert into private.contacts (owner_id, contact_id, circle_id)
values (tests.uid(1), tests.uid(2), tests.circle(2));

insert into private.blocks (id, blocker_id, blocked_id, shown_name)
values (gen_random_uuid(), tests.uid(1), tests.uid(4), 'View 4');

-- Anyone else.
select is(
  tests.view(3, 1), tests.face('view_1'),
  'a stranger gets the names only while everything is off'
);
select tests.switches(1, true, true, true);
select is(
  tests.view(3, 1), tests.face('view_1', p_photo => 'main.jpg'),
  'a public main photo is all a stranger gets, whatever else is on'
);
select tests.switches(1, false, false, false);
select tests.switches(2, true, true, true);
select is(
  tests.view(3, 1), tests.face('view_1'),
  'another circle''s switches do nothing for a stranger'
);

-- Added by the owner.
select tests.switches(2, false, false, false);
select is(
  tests.view(2, 1),
  tests.face('view_1', p_photo => 'work.jpg', p_bio => 'Work bio'),
  'an added viewer gets their circle''s photo and bio'
);
select tests.switches(2, true, false, false);
select is(
  tests.view(2, 1),
  tests.face('view_1', p_photo => 'work.jpg', p_bio => 'Work bio'),
  'the public photo switch changes nothing for an added viewer'
);
select tests.switches(2, false, true, false);
select is(
  tests.view(2, 1),
  tests.face('view_1', 'work.jpg', 'Work bio', p_phone => '+20100'),
  'the phone switch shows the phone number'
);
select tests.switches(2, false, false, true);
select is(
  tests.view(2, 1),
  tests.face(
    'view_1', 'work.jpg', 'Work bio',
    p_last_seen => '2027-01-01 10:00+00'
  ),
  'the last seen switch shows last seen'
);
select tests.switches(2, false, false, false);
select tests.switches(1, true, true, true);
select is(
  tests.view(2, 1),
  tests.face('view_1', p_photo => 'work.jpg', p_bio => 'Work bio'),
  'the main circle''s switches do nothing for someone in another circle'
);
select tests.switches(1, false, false, false);
update private.circles
set show_typing = true, show_read_receipts = true, show_hold_until = true
where id = tests.circle(2);
select is(
  tests.view(2, 1),
  tests.face('view_1', p_photo => 'work.jpg', p_bio => 'Work bio'),
  'the typing, read receipt and hold switches are not part of a face'
);

-- Blocked.
select tests.switches(1, true, true, true);
select is(tests.view(4, 1), null, 'a blocked viewer gets nothing');
select is(
  tests.view(3, 5), null,
  'which is what an account that does not exist gives'
);
update private.accounts set status = 'suspended' where id = tests.uid(1);
select is(tests.view(3, 1), null, 'an account that is not active gives nothing');
update private.accounts set status = 'active' where id = tests.uid(1);
select is(
  tests.view(1, 4), jsonb_build_object(
    'username', 'view_4', 'display_name', 'View 4', 'photo_path', null,
    'bio', null, 'phone', null, 'last_seen_at', null
  ),
  'a block works one way only'
);
select tests.switches(1, false, false, false);

-- A group with the owner (hidden username), 2, 3, 4 and 7.
insert into private.chats (id, kind, crypto_group_id, current_epoch)
values (tests.chat(), 'group', '\x01', 0);

insert into private.chat_members (
  chat_id, member_tag, account_id, role, circle_id, hide_username, state
)
select tests.chat(), tests.tag(n), tests.uid(n), 'member',
  tests.circle(case when n = 1 then 1 else n + 10 end), n = 1, 'active'
from unnest(array[1, 2, 3, 4, 7]) as n;

select is(
  tests.member(3, 1), tests.face(null),
  'a hidden username is left out for a group member'
);
select is(
  tests.member(2, 1),
  tests.face(null, p_photo => 'work.jpg', p_bio => 'Work bio'),
  'the face follows the circle the owner put the viewer in, not the group'
);
insert into private.contacts (owner_id, contact_id, circle_id)
values (tests.uid(3), tests.uid(1), tests.circle(13));
select is(
  tests.member(3, 1), tests.face('view_1'),
  'a viewer who added that person still knows the username'
);
delete from private.contacts where owner_id = tests.uid(3);
update private.chat_members set hide_username = false
where member_tag = tests.tag(1);
select is(
  tests.member(3, 1), tests.face('view_1'),
  'a username that is not hidden is given'
);
update private.chat_members set hide_username = true
where member_tag = tests.tag(1);
select is(tests.member(4, 1), null, 'a blocked group member gets nothing');
select is(tests.member(6, 1), null, 'someone outside the group gets nothing');
select is(tests.member(3, 6), null, 'an unknown tag gives nothing');

insert into private.chats (id, kind, direct_low, direct_high,
  crypto_group_id, current_epoch)
values ('00000000-0000-4000-8000-00000000eb02', 'direct', tests.uid(1),
  tests.uid(3), '\x02', 0);
insert into private.chat_members (
  chat_id, member_tag, account_id, role, state
)
select '00000000-0000-4000-8000-00000000eb02', tests.tag(n), tests.uid(n),
  'member', 'active'
from unnest(array[1, 3]) as n;
select tests.sign_in(3);
select is(
  public.view_member_profile(
    tests.device(3), '00000000-0000-4000-8000-00000000eb02', tests.tag(1)
  ),
  null,
  'direct chats are not looked up by tag'
);

-- Leaving.
update private.chat_members set left_at = now()
where member_tag = tests.tag(1);
select is(
  tests.member(3, 1), tests.face(null),
  'someone who left is still known while their row is kept'
);
update private.chat_members set left_at = null
where member_tag = tests.tag(1);
update private.chat_members set left_at = now()
where member_tag = tests.tag(7);
select is(
  tests.member(7, 1), null,
  'someone who left by choice sees no members'
);

-- Removed while a hold is on: nothing may change until the removal arrives.
insert into private.messages (
  id, chat_id, sender_tag, label, generation, epoch, ciphertext
) values (
  gen_random_uuid(), tests.chat(), tests.tag(2), 'key_change', 1, 0, '\x01'
);
insert into private.deliveries (
  recipient_id, seq, chat_id, hold_class, expires_at
)
select tests.uid(7), max(m.seq), tests.chat(), 'removal',
  now() + interval '30 days'
from private.messages m;
select is(
  tests.member(7, 1), tests.face(null),
  'a removal that is still waiting changes nothing'
);
delete from private.deliveries where recipient_id = tests.uid(7);
select is(tests.member(7, 1), null, 'once it has arrived they see nothing');

-- Removing and moving a contact only changes what is shown.
update private.contacts set circle_id = tests.circle(1)
where owner_id = tests.uid(1);
select is(
  tests.view(2, 1),
  tests.face('view_1', p_photo => 'main.jpg', p_bio => 'Main bio'),
  'a moved contact sees the new circle''s face'
);
delete from private.contacts where owner_id = tests.uid(1);
select is(
  tests.view(2, 1), tests.face('view_1'),
  'a removed contact sees what a stranger sees'
);

-- A photo path is given exactly when the photo can be read.
select tests.sign_in(3);
select ok(
  not private.can_read_avatar('main.jpg'),
  'a photo that is not given cannot be read'
);
select tests.switches(1, true, false, false);
select tests.sign_in(3);
select ok(
  private.can_read_avatar('main.jpg') and not private.can_read_avatar('work.jpg'),
  'and the one that is given can'
);

-- Who may call.
select tests.sign_in(3);
select throws_ok(
  $$select public.view_profile(tests.device(2), tests.uid(1))$$,
  'P0001', 'device_not_active',
  'only the caller''s active phone'
);
select throws_ok(
  $$select public.view_member_profile(
      tests.device(2), tests.chat(), tests.tag(1))$$,
  'P0001', 'device_not_active',
  'for members too'
);
select ok(
  not has_function_privilege(
    'anon', 'public.view_profile(uuid, uuid)', 'execute')
  and not has_function_privilege(
    'anon', 'public.view_member_profile(uuid, uuid, uuid)', 'execute')
  and has_function_privilege(
    'authenticated', 'public.view_profile(uuid, uuid)', 'execute'),
  'only signed-in users may call them'
);

-- Views are limited, and every answer is counted, including "nothing".
select is(
  (select count from private.rate_limits
    where account_id = tests.uid(4) and action = 'profile_views_per_hour'),
  2::bigint,
  'views that give nothing are counted'
);
update private.app_limits set value = 2
where name = 'profile_views_per_hour';
select tests.sign_in(4);
select throws_ok(
  $$select public.view_profile(tests.device(4), tests.uid(3))$$,
  'P0001', 'rate_limited',
  'the hourly limit holds'
);
select throws_ok(
  $$select public.view_member_profile(
      tests.device(4), tests.chat(), tests.tag(3))$$,
  'P0001', 'rate_limited',
  'and is shared by both ways of looking'
);
update private.app_limits set value = 300
where name = 'profile_views_per_hour';

select * from finish();

rollback;
