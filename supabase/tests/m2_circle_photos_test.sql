begin;

\ir harness.psql

select plan(46);

-- Users 1 to 6: the owner, someone in the owner's Work circle, a stranger,
-- someone the owner blocked, someone with no account yet, and another owner.
create function tests.uid(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000d00' || p_n)::uuid;
$$;

create function tests.device(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000df0' || p_n)::uuid;
$$;

create function tests.circle(p_n integer)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select ('00000000-0000-4000-8000-00000000cc' || lpad(p_n::text, 2, '0'))::uuid;
$$;

create function tests.photo(p_n integer)
returns text
language sql
immutable
set search_path = ''
as $$
  select '00000000-0000-4000-8000-0000000000' || lpad(p_n::text, 2, '0') || '.jpg';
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

-- What the Storage API does for one request, as the signed-in role.
create function tests.visible(p_n integer, p_operation text)
returns text[]
language plpgsql
set search_path = ''
as $$
declare
  v_names text[];
begin
  perform tests.sign_in(p_n);
  perform set_config('storage.operation', p_operation, true);
  set local role authenticated;
  select coalesce(array_agg(right(name, 6) order by name), '{}')
    into v_names
  from storage.objects
  where bucket_id = 'avatars';
  reset role;
  return v_names;
end;
$$;

create function tests.download(p_n integer)
returns text[]
language sql
set search_path = ''
as $$
  select tests.visible(p_n, 'storage.object.get_authenticated');
$$;

create function tests.upload(p_n integer, p_name text)
returns void
language plpgsql
set search_path = ''
as $$
declare
  v_owner text := tests.uid(p_n)::text;
begin
  perform tests.sign_in(p_n);
  set local role authenticated;
  insert into storage.objects (bucket_id, name, owner_id)
  values ('avatars', p_name, v_owner);
  reset role;
end;
$$;

create function tests.remove(p_n integer, p_name text)
returns integer
language plpgsql
set search_path = ''
as $$
declare
  v_count integer;
begin
  perform tests.sign_in(p_n);
  perform set_config('storage.operation', 'storage.object.delete_many', true);
  -- The Storage API sets this before it deletes.
  perform set_config('storage.allow_delete_query', 'true', true);
  set local role authenticated;
  delete from storage.objects where bucket_id = 'avatars' and name = p_name;
  get diagnostics v_count = row_count;
  reset role;
  return v_count;
end;
$$;

select tests.create_signed_in_user(tests.uid(n), 'photo' || n || '@example.com')
from generate_series(1, 6) as n;

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
)
select tests.uid(n), 'photo_' || n, 'Photo ' || n, 'Africa/Cairo', '\x01',
  'active'
from unnest(array[1, 2, 3, 4, 6]) as n;

insert into private.devices (
  id, account_id, platform, app_version, state, identity_key
)
select tests.device(n), tests.uid(n), 'android', '1.0.0', 'active', '\x01'
from unnest(array[1, 6]) as n;

-- Circle 1 is the owner's main circle, circle 2 is Work.
insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (tests.circle(1), tests.uid(1), true, '\x01', true, true, true),
  (tests.circle(2), tests.uid(1), false, '\x01', true, true, true),
  (tests.circle(3), tests.uid(6), true, '\x01', true, true, true);

insert into private.contacts (owner_id, contact_id, circle_id)
values (tests.uid(1), tests.uid(2), tests.circle(2));

insert into private.blocks (id, blocker_id, blocked_id, shown_name)
values (gen_random_uuid(), tests.uid(1), tests.uid(4), 'Photo 4');

select results_eq(
  $$select public, file_size_limit, allowed_mime_types
    from storage.buckets where id = 'avatars'$$,
  $$values (false, 500000::bigint, array['image/jpeg'])$$,
  'the avatars bucket is private and takes small JPEG files'
);

-- Names as new_circle_photo records them, with numbers the tests know.
create function tests.issue(p_n integer, p_name text)
returns void
language sql
set search_path = ''
as $$
  insert into private.avatar_uploads (name, account_id)
  values (p_name, tests.uid(p_n));
$$;

select tests.sign_in(1);
select matches(
  public.new_circle_photo(tests.device(1)),
  '^[0-9a-f]{8}-([0-9a-f]{4}-){3}[0-9a-f]{12}\.jpg$',
  'the server issues a random name'
);
select throws_ok(
  $$select public.new_circle_photo(tests.device(6))$$,
  'P0001', 'device_not_active',
  'only the active phone is given a name'
);

select tests.issue(1, tests.photo(1));
select tests.issue(1, tests.photo(2));
select lives_ok(
  $$select tests.upload(1, tests.photo(1)); select tests.upload(1, tests.photo(2))$$,
  'an account can upload under its names'
);
select throws_ok(
  $$select tests.upload(1, tests.photo(9))$$,
  '42501', null,
  'a name the server did not issue is refused'
);
reset role;
select tests.issue(1, tests.photo(7));
select throws_ok(
  $$select tests.upload(6, tests.photo(7))$$,
  '42501', null,
  'another account cannot use the name'
);
reset role;
select throws_ok(
  $$select tests.upload(5, tests.photo(9))$$,
  '42501', null,
  'a user without an account cannot upload'
);
reset role;

-- Setting it.
select tests.sign_in(1);
select lives_ok(
  $$select public.set_circle_photo(tests.device(1), tests.circle(1), tests.photo(1));
    select public.set_circle_photo(tests.device(1), tests.circle(2), tests.photo(2))$$,
  'the owner puts a photo on each circle'
);
select throws_ok(
  $$select public.set_circle_photo(tests.device(1), tests.circle(1), tests.photo(2))$$,
  'P0001', 'invalid_photo',
  'one photo cannot be on two circles'
);
select throws_ok(
  $$select public.set_circle_photo(tests.device(1), tests.circle(1), tests.photo(8))$$,
  'P0001', 'invalid_photo',
  'a photo that was never uploaded is refused'
);
select throws_ok(
  $$select public.set_circle_photo(tests.device(1), tests.circle(3), tests.photo(1))$$,
  'P0001', 'invalid_photo',
  'another user''s circle with a photo already used is refused'
);
select throws_ok(
  $$select public.set_circle_photo(tests.device(6), tests.circle(1), tests.photo(1))$$,
  'P0001', 'device_not_active',
  'another user''s phone is refused'
);
select tests.sign_in(6);
select throws_ok(
  $$select public.set_circle_photo(tests.device(6), tests.circle(3), tests.photo(1))$$,
  'P0001', 'invalid_photo',
  'another user cannot put a photo they did not upload on their circle'
);

-- Who may open which path.
select is(
  tests.download(1), array['01.jpg', '02.jpg'],
  'the owner opens their own photos'
);
select is(
  tests.download(2), array['02.jpg'],
  'someone in Work opens the Work photo only'
);
select is(
  tests.download(3), '{}'::text[],
  'a stranger who knows the path opens nothing'
);

update private.circles set photo_public = true
where id in (tests.circle(1), tests.circle(2));

select is(
  tests.download(3), array['01.jpg'],
  'a stranger opens the public main photo, never another circle''s'
);
select is(
  tests.download(2), array['02.jpg'],
  'someone added sees their circle''s photo, not the public one'
);
select is(
  tests.download(4), '{}'::text[],
  'someone blocked opens nothing'
);
select is(
  tests.download(5), '{}'::text[],
  'a user without an account opens nothing'
);
select is(
  tests.visible(3, 'storage.object.list'), '{}'::text[],
  'a stranger cannot list public photos'
);
select is(
  tests.visible(2, 'storage.object.sign'), '{}'::text[],
  'a viewer cannot make a link that outlives the permission'
);
select set_config('request.jwt.claim.sub', '', true);
select set_config('request.jwt.claims', '', true);
set local role anon;
select is(
  (select count(*)::bigint from storage.objects where bucket_id = 'avatars'),
  0::bigint,
  'without signing in nothing is visible'
);
reset role;

update private.contacts set circle_id = tests.circle(1)
where owner_id = tests.uid(1);
select is(
  tests.download(2), array['01.jpg'],
  'moving someone changes what they may open'
);
update private.accounts set status = 'deleting' where id = tests.uid(1);
select is(
  tests.download(2), '{}'::text[],
  'the photos of a deleted account open for nobody else'
);
update private.accounts set status = 'active' where id = tests.uid(1);

-- Trying a name must not say whether a photo is there.
select throws_ok(
  $$select tests.upload(4, tests.photo(1))$$,
  '42501', null,
  'someone blocked is refused for a name in use'
);
reset role;
select throws_ok(
  $$select tests.upload(4, tests.photo(9))$$,
  '42501', null,
  'and in the same way for a name that is not'
);
reset role;
select throws_ok(
  $$select tests.upload(1, tests.photo(1))$$,
  '42501', null,
  'a name that was put on a circle cannot be used again'
);
reset role;

-- Storage looks for a move's destination before it checks permission, so a
-- move must find no source at all.
select is(
  tests.visible(1, 'storage.object.move'), '{}'::text[],
  'nothing can be moved, not even one''s own photo'
);

-- Storage looks a single delete's row up before it checks permission, and
-- would answer differently for a photo that is there. Every such request is
-- refused, before any row matters.
create function tests.remove_one(p_n integer, p_name text, p_operation text)
returns void
language plpgsql
set search_path = ''
as $$
begin
  perform tests.sign_in(p_n);
  perform set_config('storage.operation', p_operation, true);
  perform set_config('storage.allow_delete_query', 'true', true);
  set local role authenticated;
  delete from storage.objects where bucket_id = 'avatars' and name = p_name;
  reset role;
end;
$$;

select throws_ok(
  $$select tests.remove_one(4, tests.photo(1), 'storage.object.delete')$$,
  '42501', 'one file cannot be deleted on its own',
  'a single delete is refused for a name in use'
);
reset role;
select throws_ok(
  $$select tests.remove_one(4, tests.photo(9), 'storage.object.delete')$$,
  '42501', 'one file cannot be deleted on its own',
  'and in the same way for a name that is not'
);
reset role;
select throws_ok(
  $$select tests.remove_one(4, tests.photo(1), 'storage.s3.object.delete')$$,
  '42501', 'one file cannot be deleted on its own',
  'the S3 form is refused for a name in use'
);
reset role;
select throws_ok(
  $$select tests.remove_one(4, tests.photo(9), 'storage.s3.object.delete')$$,
  '42501', 'one file cannot be deleted on its own',
  'and for a name that is not'
);
reset role;
select throws_ok(
  $$select tests.remove_one(1, tests.photo(2), 'storage.object.delete')$$,
  '42501', 'one file cannot be deleted on its own',
  'the owner removes files with the list form only'
);
reset role;

-- A new photo, and removing the old one.
select is(tests.remove(1, tests.photo(1)), 0, 'a photo in use is kept');
select tests.issue(1, tests.photo(3));
select tests.upload(1, tests.photo(3));
select tests.sign_in(1);
select public.set_circle_photo(tests.device(1), tests.circle(1), tests.photo(3));
select results_eq(
  $$select * from public.unused_circle_photos(tests.device(1))$$,
  $$values (tests.photo(1))$$,
  'the replaced photo is listed for removal'
);
select tests.sign_in(6);
select is_empty(
  $$select * from public.unused_circle_photos(tests.device(6))$$,
  'another user is told nothing about it'
);
select is(tests.remove(6, tests.photo(1)), 0, 'another user cannot remove it');
select is(tests.remove(1, tests.photo(1)), 1, 'the owner removes it');

-- The limit: stored photos and issued names together.
delete from private.avatar_uploads;
insert into storage.objects (bucket_id, name, owner_id)
select 'avatars', 'filler-' || n, tests.uid(1)::text
from generate_series(1, 47) as n;
select tests.sign_in(1);
select lives_ok(
  $$select public.new_circle_photo(tests.device(1))$$,
  'the fiftieth name is issued'
);
select throws_ok(
  $$select public.new_circle_photo(tests.device(1))$$,
  'P0001', 'too_many_photos',
  'a name that is not used yet counts, so there is no fifty-first'
);
update private.avatar_uploads
set created_at = now() - interval '2 hours';
select lives_ok(
  $$select public.new_circle_photo(tests.device(1))$$,
  'a name never used is forgotten after an hour'
);

-- An upload that never reached a circle gives its name up when it is listed.
delete from private.avatar_uploads;
select tests.issue(1, tests.photo(5));
select tests.upload(1, tests.photo(5));
select tests.sign_in(1);
select count(*) from public.unused_circle_photos(tests.device(1));
select is_empty(
  $$select name from private.avatar_uploads$$,
  'a listed upload cannot be used again'
);

select is(
  (
    select count(*)::bigint
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname in ('public', 'private')
      and p.proname in (
        'set_circle_photo', 'unused_circle_photos', 'new_circle_photo'
      )
      and p.prosecdef
      and p.proconfig @> array['search_path=""']
  ),
  6::bigint,
  'the photo functions are elevated with an empty search path'
);
select ok(
  has_function_privilege('authenticated', 'public.set_circle_photo(uuid, uuid, text)', 'EXECUTE')
    and not has_function_privilege('anon', 'public.set_circle_photo(uuid, uuid, text)', 'EXECUTE')
    and has_function_privilege('authenticated', 'public.unused_circle_photos(uuid)', 'EXECUTE')
    and not has_function_privilege('anon', 'public.unused_circle_photos(uuid)', 'EXECUTE')
    and has_function_privilege('authenticated', 'public.new_circle_photo(uuid)', 'EXECUTE')
    and not has_function_privilege('anon', 'public.new_circle_photo(uuid)', 'EXECUTE'),
  'only signed-in users may run them'
);
select is(
  (
    select count(*)::bigint from pg_policies
    where schemaname = 'storage' and tablename = 'objects' and cmd = 'UPDATE'
  ),
  0::bigint,
  'nothing can be overwritten'
);

select * from finish();
rollback;
