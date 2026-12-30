-- Contacts, add requests, invite links, and blocks.
--
-- contacts and invite_links store the owner with the circle and reference
-- circles (id, account_id), so a row cannot be filed under another person's
-- circle. A contact cannot be the owner. Circle deletion is refused while
-- contacts still use that circle.
--
-- add_requests.intro_chat_id is stored now. The chats table arrives in
-- M1-17, which adds that foreign key. blocks.from_chat_id stays a plain
-- uuid, as section 5 lists it.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.contacts (
  owner_id uuid not null references private.accounts (id) on delete cascade,
  contact_id uuid not null references private.accounts (id) on delete cascade,
  circle_id uuid not null,
  created_at timestamptz not null default now(),
  primary key (owner_id, contact_id),
  constraint contacts_not_self check (contact_id <> owner_id),
  constraint contacts_circle_owner_fkey
    foreign key (circle_id, owner_id)
    references private.circles (id, account_id)
    on delete restrict
);

comment on table private.contacts is
  'One direction. The sender places the recipient in a circle before acceptance.';

create index contacts_contact_id_idx on private.contacts (contact_id);

create index contacts_circle_id_owner_id_idx
  on private.contacts (circle_id, owner_id);

create table private.add_requests (
  id uuid primary key,
  from_account uuid not null references private.accounts (id) on delete cascade,
  to_account uuid not null references private.accounts (id) on delete cascade,
  intro_chat_id uuid,
  used_intro boolean not null default false,
  status text not null,
  created_at timestamptz not null default now(),
  decided_at timestamptz,
  constraint add_requests_status_check check (
    status in ('pending', 'accepted', 'declined', 'cancelled')
  )
);

comment on table private.add_requests is
  'Add requests between two accounts. intro_chat_id gains its chats foreign key in M1-17.';

comment on column private.add_requests.intro_chat_id is
  'The chat carrying the intro. Foreign key to chats is added in M1-17.';

create index add_requests_from_account_idx
  on private.add_requests (from_account);

create index add_requests_to_account_idx
  on private.add_requests (to_account);

create index add_requests_intro_chat_id_idx
  on private.add_requests (intro_chat_id);

create unique index add_requests_one_pending_pair
  on private.add_requests (from_account, to_account)
  where status = 'pending';

create table private.invite_links (
  id uuid primary key,
  owner_id uuid not null,
  circle_id uuid not null,
  token_hash bytea not null,
  expires_at timestamptz not null,
  used_by uuid,
  used_at timestamptz,
  revoked_at timestamptz,
  constraint invite_links_token_hash_key unique (token_hash),
  constraint invite_links_circle_owner_fkey
    foreign key (circle_id, owner_id)
    references private.circles (id, account_id)
    on delete cascade
);

comment on table private.invite_links is
  'One-use invite links. Only the token hash is stored. Redeeming locks the row.';

create index invite_links_circle_id_owner_id_idx
  on private.invite_links (circle_id, owner_id);

create table private.blocks (
  id uuid primary key,
  blocker_id uuid not null references private.accounts (id) on delete cascade,
  blocked_id uuid not null references private.accounts (id) on delete cascade,
  shown_name text not null,
  from_chat_id uuid,
  created_at timestamptz not null default now(),
  constraint blocks_pair_key unique (blocker_id, blocked_id)
);

comment on table private.blocks is
  'One block per pair. Unblock uses id, never the blocked account ID.';

create index blocks_blocked_id_idx on private.blocks (blocked_id);

create or replace function private.accounts_delete_circles()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  -- Contacts refuse circle deletion, so relationship rows for this account
  -- must go first. Account deletion may then remove the main circle.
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

alter table private.contacts enable row level security;
alter table private.add_requests enable row level security;
alter table private.invite_links enable row level security;
alter table private.blocks enable row level security;

revoke all on table private.contacts from public, anon, authenticated, service_role;
revoke all on table private.add_requests from public, anon, authenticated, service_role;
revoke all on table private.invite_links from public, anon, authenticated, service_role;
revoke all on table private.blocks from public, anon, authenticated, service_role;

revoke all on function private.accounts_delete_circles()
  from public, anon, authenticated, service_role;
