-- M2-11 View a profile.
--
-- database-server.md section 10.9 and R-FACE-1 to R-FACE-5.
--
-- visible_face is the one place the face rules are written down. The profile
-- functions return it, and can_read_avatar asks it which photo may be read, so
-- the two cannot drift apart.
--
-- "Nothing" is SQL null. A blocked viewer, an account that is not there or not
-- active, and a member who cannot be looked up all get it, without a refusal,
-- so none of them can be told apart. A value that may not be seen is null, the
-- same as one that was never set.
--
-- The hourly limit is a counter in a table, which a request that fails rolls
-- back, and a caller can make one fail by casting the result. The functions
-- return one jsonb value so that such an error never carries any of it: what a
-- face holds is only ever read by a call that was counted.

create function private.visible_face(p_owner uuid, p_viewer uuid)
returns jsonb
language sql
stable
set search_path = ''
as $$
  select pg_catalog.jsonb_build_object(
    'username', o.username,
    'display_name', o.display_name,
    'photo_path',
      case when ct.circle_id is not null or c.photo_public
        then c.photo_path end,
    'bio', case when ct.circle_id is not null then c.bio end,
    'phone',
      case when ct.circle_id is not null and c.show_phone then o.phone end,
    'last_seen_at',
      case when ct.circle_id is not null and c.show_last_seen
        then o.last_seen_at end
  )
  from private.accounts o
  left join private.contacts ct
    on ct.owner_id = o.id
   and ct.contact_id = p_viewer
  -- The circle the owner put the viewer in, or else the main circle.
  left join private.circles c
    on c.account_id = o.id
   and case
     when ct.circle_id is null then c.is_main
     else c.id = ct.circle_id
   end
  where o.id = p_owner
    and o.status = 'active'
    and not exists (
      select 1
      from private.blocks b
      where b.blocker_id = o.id
        and b.blocked_id = p_viewer
    );
$$;

comment on function private.visible_face(uuid, uuid) is
  'What the viewer may see of the owner, or null for nothing. Does not check who is calling.';

create or replace function private.can_read_avatar(p_name text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from private.circles c
    join private.accounts v on v.id = auth.uid() and v.status = 'active'
    where c.photo_path = p_name
      and private.visible_face(c.account_id, v.id) ->> 'photo_path' = p_name
  );
$$;

create function private.view_profile(p_device_id uuid, p_account_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
begin
  v_account := private.require_active_account(p_device_id);

  -- Before the lookup, so that every answer costs the same.
  perform private.enforce_rate_limit(v_account.id, 'profile_views_per_hour');

  return private.visible_face(p_account_id, v_account.id);
end;
$$;

comment on function private.view_profile(uuid, uuid) is
  'One account''s face as the caller may see it.';

-- A group member is named by their tag, so that no account ID is given out.
create function private.view_member_profile(
  p_device_id uuid,
  p_chat_id uuid,
  p_member_tag uuid
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_account private.accounts;
  v_owner uuid;
  v_hidden boolean;
  v_face jsonb;
begin
  v_account := private.require_active_account(p_device_id);

  perform private.enforce_rate_limit(v_account.id, 'profile_views_per_hour');

  -- The caller is in the group, or does not know yet that they were removed:
  -- a removal waits like everything else in a hold (R-HOLD-6). Someone who
  -- left stays here while their row does, for messages still on the way.
  select m.account_id, m.hide_username
    into v_owner, v_hidden
  from private.chat_members m
  join private.chats c on c.id = m.chat_id and c.kind = 'group'
  where m.chat_id = p_chat_id
    and m.member_tag = p_member_tag
    and (
      exists (
        select 1
        from private.chat_members mine
        where mine.chat_id = p_chat_id
          and mine.account_id = v_account.id
          and mine.left_at is null
      )
      or exists (
        select 1
        from private.deliveries d
        where d.chat_id = p_chat_id
          and d.recipient_id = v_account.id
          and d.hold_class = 'removal'
          and d.discarded_at is null
      )
    );

  if v_owner is null then
    return null;
  end if;

  v_face := private.visible_face(v_owner, v_account.id);

  -- A viewer who added this person knows the username already.
  if v_hidden and not exists (
    select 1
    from private.contacts ct
    where ct.owner_id = v_account.id
      and ct.contact_id = v_owner
  ) then
    v_face := v_face || '{"username": null}'::jsonb;
  end if;

  return v_face;
end;
$$;

comment on function private.view_member_profile(uuid, uuid, uuid) is
  'One group member''s face as the caller may see it.';

create function public.view_profile(p_device_id uuid, p_account_id uuid)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.view_profile(p_device_id, p_account_id);
$$;

comment on function public.view_profile(uuid, uuid) is
  'A profile. Requires the active phone.';

create function public.view_member_profile(
  p_device_id uuid,
  p_chat_id uuid,
  p_member_tag uuid
)
returns jsonb
language sql
security definer
set search_path = ''
as $$
  select private.view_member_profile(p_device_id, p_chat_id, p_member_tag);
$$;

comment on function public.view_member_profile(uuid, uuid, uuid) is
  'A group member''s profile. Requires the active phone.';

revoke all on function private.visible_face(uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.view_profile(uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.view_member_profile(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.view_profile(uuid, uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.view_member_profile(uuid, uuid, uuid)
  from public, anon, authenticated, service_role;
grant execute on function public.view_profile(uuid, uuid) to authenticated;
grant execute on function public.view_member_profile(uuid, uuid, uuid)
  to authenticated;
