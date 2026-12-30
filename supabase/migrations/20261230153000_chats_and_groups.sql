-- Chats, group details, members, invites, waiting key changes, and reports.
--
-- Direct chats store the two accounts in sorted order, and that pair is
-- unique. Group members store account_id with circle_id and reference
-- circles (id, account_id), so a row cannot be filed under another person's
-- circle. Circle deletion is refused while a group membership still uses
-- that circle, including a departed member whose row is kept.
--
-- add_requests.intro_chat_id gains its foreign key now that chats exists.
-- blocks.from_chat_id stays a plain uuid, as section 5 lists it.
--
-- key_change_reports.reason is text. Section 6 asks for a fixed list matching
-- security.md section 5, and that section names the checks without listing
-- stored reason values.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.chats (
  id uuid primary key,
  kind text not null,
  direct_low uuid references private.accounts (id) on delete cascade,
  direct_high uuid references private.accounts (id) on delete cascade,
  crypto_group_id bytea not null,
  generation smallint not null default 1,
  current_epoch bigint not null,
  join_data bytea,
  paused_at timestamptz,
  last_repair_at timestamptz,
  last_routine_change_at timestamptz,
  created_at timestamptz not null default now(),
  constraint chats_kind_check check (kind in ('direct', 'group')),
  constraint chats_generation_positive check (generation >= 1),
  constraint chats_current_epoch_nonnegative check (current_epoch >= 0),
  constraint chats_direct_pair_check check (
    (
      kind = 'direct'
      and direct_low is not null
      and direct_high is not null
      and direct_low < direct_high
    )
    or (
      kind = 'group'
      and direct_low is null
      and direct_high is null
    )
  )
);

comment on table private.chats is
  'One row per direct chat or group. Direct chats store the two accounts in sorted order.';

create index chats_direct_low_idx on private.chats (direct_low);

create index chats_direct_high_idx on private.chats (direct_high);

create unique index chats_one_direct_pair
  on private.chats (direct_low, direct_high)
  where kind = 'direct';

create table private.group_details (
  chat_id uuid primary key references private.chats (id) on delete cascade,
  name text not null,
  photo_path text,
  allow_voice boolean not null,
  allow_image boolean not null,
  allow_file boolean not null,
  constraint group_details_name_length check (
    char_length(name) between 1 and 60
  )
);

comment on table private.group_details is
  'Server-readable group name, photo and allowed media types.';

create table private.chat_members (
  chat_id uuid not null references private.chats (id) on delete cascade,
  member_tag uuid not null,
  account_id uuid not null references private.accounts (id) on delete cascade,
  role text not null,
  moderator_since timestamptz,
  circle_id uuid,
  hide_username boolean not null default false,
  state text not null,
  release_generation smallint,
  release_epoch bigint,
  rejected_changes smallint not null default 0,
  joined_at timestamptz not null default now(),
  left_at timestamptz,
  primary key (chat_id, member_tag),
  constraint chat_members_role_check check (
    role in ('admin', 'moderator', 'member')
  ),
  constraint chat_members_state_check check (
    state in ('joining', 'active', 'locked_out')
  ),
  constraint chat_members_release_pair_check check (
    (release_generation is null) = (release_epoch is null)
  ),
  constraint chat_members_rejected_changes_nonnegative check (
    rejected_changes >= 0
  ),
  constraint chat_members_circle_account_fkey
    foreign key (circle_id, account_id)
    references private.circles (id, account_id)
    on delete restrict
);

comment on table private.chat_members is
  'Membership rows are kept after leaving, because held messages still need the circle.';

comment on column private.chat_members.account_id is
  'Never sent to other members. Other people receive member_tag.';

create index chat_members_account_id_idx
  on private.chat_members (account_id);

create index chat_members_circle_id_account_id_idx
  on private.chat_members (circle_id, account_id);

create unique index chat_members_one_active_account
  on private.chat_members (chat_id, account_id)
  where left_at is null;

create unique index chat_members_one_active_admin
  on private.chat_members (chat_id)
  where role = 'admin' and left_at is null;

create table private.group_invites (
  id uuid primary key,
  chat_id uuid not null references private.chats (id) on delete cascade,
  inviter_tag uuid not null,
  invitee_id uuid not null references private.accounts (id) on delete cascade,
  status text not null,
  new_tag uuid not null,
  created_at timestamptz not null default now(),
  decided_at timestamptz,
  constraint group_invites_status_check check (
    status in ('pending', 'accepted', 'declined', 'cancelled')
  )
);

comment on table private.group_invites is
  'Invite metadata only. The signed invite and its one-time private key never enter this table.';

create index group_invites_chat_id_idx on private.group_invites (chat_id);

create index group_invites_invitee_id_idx on private.group_invites (invitee_id);

create unique index group_invites_one_pending_invitee
  on private.group_invites (chat_id, invitee_id)
  where status = 'pending';

create table private.member_changes (
  id bigint generated always as identity primary key,
  chat_id uuid not null references private.chats (id) on delete cascade,
  member_tag uuid not null,
  kind text not null,
  old_key bytea,
  key_package bytea,
  signed_invite bytea,
  needs_approval boolean not null,
  state text not null,
  created_at timestamptz not null default now(),
  constraint member_changes_kind_check check (kind in ('add', 'remove')),
  constraint member_changes_state_check check (state in ('waiting', 'failed'))
);

comment on table private.member_changes is
  'Key changes another member''s phone must make. The row is deleted when done.';

create index member_changes_chat_id_idx on private.member_changes (chat_id);

create unique index member_changes_one_waiting
  on private.member_changes (chat_id, member_tag, kind)
  where state = 'waiting';

create table private.key_change_reports (
  chat_id uuid not null references private.chats (id) on delete cascade,
  generation smallint not null,
  epoch bigint not null,
  reporter_tag uuid not null,
  maker_tag uuid not null,
  reason text not null,
  created_at timestamptz not null default now(),
  primary key (chat_id, generation, epoch, reporter_tag),
  constraint key_change_reports_reason_present check (reason <> '')
);

comment on table private.key_change_reports is
  'Rejected key changes. Rows are deleted after 90 days.';

alter table private.add_requests
  add constraint add_requests_intro_chat_id_fkey
  foreign key (intro_chat_id)
  references private.chats (id)
  on delete set null;

comment on table private.add_requests is
  'Add requests between two accounts. intro_chat_id references chats.';

comment on column private.add_requests.intro_chat_id is
  'The chat carrying the intro.';

create function private.group_details_require_group_chat()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_kind text;
begin
  select c.kind
    into v_kind
  from private.chats c
  where c.id = new.chat_id;

  if v_kind is distinct from 'group' then
    raise exception 'group details belong to a group chat'
      using errcode = '23514';
  end if;

  return new;
end;
$$;

create trigger group_details_require_group_chat
before insert or update of chat_id on private.group_details
for each row
execute function private.group_details_require_group_chat();

create function private.chat_members_match_chat_kind()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_kind text;
  v_low uuid;
  v_high uuid;
begin
  select c.kind, c.direct_low, c.direct_high
    into v_kind, v_low, v_high
  from private.chats c
  where c.id = new.chat_id;

  if v_kind = 'group' and new.circle_id is null then
    raise exception 'a group member needs a circle'
      using errcode = '23514';
  end if;

  if v_kind = 'direct' and new.circle_id is not null then
    raise exception 'a direct chat member has no circle'
      using errcode = '23514';
  end if;

  if v_kind = 'direct' and new.role is distinct from 'member' then
    raise exception 'direct chats use the member role'
      using errcode = '23514';
  end if;

  if v_kind = 'direct'
     and new.account_id is distinct from v_low
     and new.account_id is distinct from v_high then
    raise exception 'a direct chat member must be one of the two accounts'
      using errcode = '23514';
  end if;

  return new;
end;
$$;

create trigger chat_members_match_chat_kind
before insert or update of chat_id, circle_id, role, account_id
on private.chat_members
for each row
execute function private.chat_members_match_chat_kind();

create function private.group_invites_require_group_chat()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_kind text;
begin
  select c.kind
    into v_kind
  from private.chats c
  where c.id = new.chat_id;

  if v_kind is distinct from 'group' then
    raise exception 'group invites belong to a group chat'
      using errcode = '23514';
  end if;

  return new;
end;
$$;

create trigger group_invites_require_group_chat
before insert or update of chat_id on private.group_invites
for each row
execute function private.group_invites_require_group_chat();

create or replace function private.accounts_delete_circles()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  -- Memberships and contacts refuse circle deletion, so those rows must go
  -- first. Account deletion may then remove the main circle.
  delete from private.chat_members
  where account_id = old.id;

  delete from private.contacts
  where owner_id = old.id
     or contact_id = old.id;

  delete from private.add_requests
  where from_account = old.id
     or to_account = old.id;

  delete from private.invite_links
  where owner_id = old.id;

  delete from private.blocks
  where blocker_id = old.id
     or blocked_id = old.id;

  perform pg_catalog.set_config('private.deleting_account_id', old.id::text, true);
  delete from private.circles
  where account_id = old.id;
  perform pg_catalog.set_config('private.deleting_account_id', '', true);
  perform pg_catalog.set_config('private.deleting_circle_id', '', true);
  return old;
end;
$$;

alter table private.chats enable row level security;
alter table private.group_details enable row level security;
alter table private.chat_members enable row level security;
alter table private.group_invites enable row level security;
alter table private.member_changes enable row level security;
alter table private.key_change_reports enable row level security;

revoke all on table private.chats from public, anon, authenticated, service_role;
revoke all on table private.group_details from public, anon, authenticated, service_role;
revoke all on table private.chat_members from public, anon, authenticated, service_role;
revoke all on table private.group_invites from public, anon, authenticated, service_role;
revoke all on table private.member_changes from public, anon, authenticated, service_role;
revoke all on table private.key_change_reports from public, anon, authenticated, service_role;

revoke all on function private.group_details_require_group_chat()
  from public, anon, authenticated, service_role;
revoke all on function private.chat_members_match_chat_kind()
  from public, anon, authenticated, service_role;
revoke all on function private.group_invites_require_group_chat()
  from public, anon, authenticated, service_role;
revoke all on function private.accounts_delete_circles()
  from public, anon, authenticated, service_role;
