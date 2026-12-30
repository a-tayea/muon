-- Media, account events, push jobs, and reports.
--
-- media_objects holds one encrypted file. The key never reaches the server.
-- media_grants keep download rights after the message row is gone. A grant
-- is waiting until the recipient confirms, then open, then done. opened_at
-- is empty while waiting, required while open, and may be empty or set when
-- done, because a grant can finish without ever being opened.
--
-- messages.media_id and resend_requests.media_id gain their foreign keys
-- now that media_objects exists. The file row cannot be deleted while a
-- message or resend still names it. uploader_id is set to null if that
-- account is deleted, so other recipients keep their grants.
--
-- account_events.kind is the section 9 list. payload holds IDs only.
--
-- push_jobs allows one unsent row per account. A second unsent insert
-- merges into that row, so a burst becomes one push. After sent_at is set,
-- a later unsent row is allowed. The merge takes a lock per account so two
-- overlapping inserts still leave one unsent row.
--
-- reports.reason is text. The plan says the reporter picks a reason and
-- does not name a stored list. evidence is a jsonb array of at most 20
-- items. chat_id is empty for a profile report. A new report needs both
-- parties. reporter_id, reported_id and chat_id are set to null if that
-- account or chat is deleted, so an open report can remain. closed_at is
-- set only while status is closed.
--
-- The media and avatars buckets are private. Upload, download and face
-- storage policies wait for the operations that enforce those rules.
-- Cleanup schedules are later work.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.media_objects (
  id uuid primary key,
  uploader_id uuid references private.accounts (id) on delete set null,
  chat_id uuid not null references private.chats (id) on delete cascade,
  label text not null,
  storage_path text not null,
  size_bytes bigint not null,
  status text not null default 'pending',
  created_at timestamptz not null default now(),
  constraint media_objects_storage_path_key unique (storage_path),
  constraint media_objects_label_check check (
    label in ('voice', 'image', 'file')
  ),
  constraint media_objects_status_check check (
    status in ('pending', 'attached')
  ),
  constraint media_objects_storage_path_present check (storage_path <> ''),
  constraint media_objects_size_bytes_positive check (size_bytes > 0)
);

comment on table private.media_objects is
  'One encrypted file. The key travels inside the message, never to the server.';

comment on column private.media_objects.uploader_id is
  'The account that uploaded the file. Set to null if that account is deleted.';

comment on column private.media_objects.storage_path is
  'Random path in the private media bucket.';

comment on column private.media_objects.size_bytes is
  'Encrypted size. The limit for the label and chat kind is checked when the upload is registered.';

create index media_objects_uploader_id_idx
  on private.media_objects (uploader_id);

create index media_objects_chat_id_idx
  on private.media_objects (chat_id);

create function private.media_objects_require_uploader()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.uploader_id is null then
    raise exception 'a new media object needs an uploader'
      using errcode = '23514';
  end if;

  return new;
end;
$$;

comment on function private.media_objects_require_uploader() is
  'A new file names its uploader. That ID may become null after deletion.';

create trigger media_objects_require_uploader
before insert on private.media_objects
for each row
execute function private.media_objects_require_uploader();

create table private.media_grants (
  media_id uuid not null references private.media_objects (id) on delete cascade,
  recipient_id uuid not null references private.accounts (id) on delete cascade,
  state text not null default 'waiting',
  opened_at timestamptz,
  primary key (media_id, recipient_id),
  constraint media_grants_state_check check (
    state in ('waiting', 'open', 'done')
  ),
  constraint media_grants_opened_at_check check (
    (
      state = 'waiting'
      and opened_at is null
    )
    or (
      state = 'open'
      and opened_at is not null
    )
    or (
      state = 'done'
    )
  )
);

comment on table private.media_grants is
  'Download rights for one recipient. The message row can disappear while the file is still waiting for a tap.';

comment on column private.media_grants.opened_at is
  'Set when the recipient confirmed the message or its resend. Empty while waiting.';

create index media_grants_recipient_id_idx
  on private.media_grants (recipient_id);

alter table private.messages
  add constraint messages_media_id_fkey
  foreign key (media_id)
  references private.media_objects (id);

alter table private.resend_requests
  add constraint resend_requests_media_id_fkey
  foreign key (media_id)
  references private.media_objects (id);

comment on column private.messages.media_id is
  'Required for voice, image and file. References media_objects.';

comment on column private.resend_requests.media_id is
  'The resend reuses this file. References media_objects.';

create table private.account_events (
  seq bigint generated always as identity primary key,
  account_id uuid not null references private.accounts (id) on delete cascade,
  kind text not null,
  payload jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  constraint account_events_kind_check check (
    kind in (
      'message_released',
      'message_delivered',
      'message_read',
      'message_expired',
      'resend_requested',
      'request_received',
      'request_accepted',
      'group_invite_received',
      'members_changed',
      'group_changed',
      'face_changed',
      'new_phone_waiting',
      'send_again_offer',
      'chat_repaired'
    )
  ),
  constraint account_events_payload_object_check check (
    jsonb_typeof(payload) = 'object'
  )
);

comment on table private.account_events is
  'Small notices from the server to one phone. The phone confirms them and they are deleted.';

comment on column private.account_events.payload is
  'IDs only. Never message text.';

create index account_events_account_id_idx
  on private.account_events (account_id);

create table private.push_jobs (
  id bigint generated always as identity primary key,
  account_id uuid not null references private.accounts (id) on delete cascade,
  attempts smallint not null default 0,
  next_attempt_at timestamptz not null default now(),
  sent_at timestamptz,
  constraint push_jobs_attempts_check check (
    attempts >= 0 and attempts <= 5
  )
);

comment on table private.push_jobs is
  'One pending push per account. A push says only to check for messages.';

create index push_jobs_account_id_idx
  on private.push_jobs (account_id);

create unique index push_jobs_one_unsent_per_account
  on private.push_jobs (account_id)
  where sent_at is null;

create function private.push_jobs_merge_unsent()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.sent_at is not null then
    return new;
  end if;

  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended(new.account_id::text, 0)
  );

  perform 1
  from private.push_jobs
  where account_id = new.account_id
    and sent_at is null
  for update;

  if found then
    return null;
  end if;

  return new;
end;
$$;

comment on function private.push_jobs_merge_unsent() is
  'A second unsent push for the same account keeps the existing row. INSERT RETURNING is empty after a merge.';

create trigger push_jobs_merge_unsent
before insert on private.push_jobs
for each row
execute function private.push_jobs_merge_unsent();

create table private.reports (
  id uuid primary key,
  reporter_id uuid references private.accounts (id) on delete set null,
  reported_id uuid references private.accounts (id) on delete set null,
  chat_id uuid references private.chats (id) on delete set null,
  source text not null,
  reason text not null,
  note text,
  evidence jsonb not null default '[]'::jsonb,
  status text not null default 'open',
  created_at timestamptz not null default now(),
  closed_at timestamptz,
  constraint reports_source_check check (
    source in ('message', 'profile', 'group', 'request')
  ),
  constraint reports_status_check check (
    status in ('open', 'reviewing', 'closed')
  ),
  constraint reports_reason_present check (reason <> ''),
  constraint reports_evidence_check check (
    jsonb_typeof(evidence) = 'array'
    and jsonb_array_length(evidence) <= 20
  ),
  constraint reports_closed_at_check check (
    (status = 'closed') = (closed_at is not null)
  )
);

create function private.reports_require_parties()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.reporter_id is null or new.reported_id is null then
    raise exception 'a new report needs a reporter and a reported account'
      using errcode = '23514';
  end if;

  return new;
end;
$$;

comment on function private.reports_require_parties() is
  'A new report names both accounts. Those IDs may become null after deletion.';

create trigger reports_require_parties
before insert on private.reports
for each row
execute function private.reports_require_parties();

comment on table private.reports is
  'Reports for the owner to review. The reported person is not told.';

comment on column private.reports.reason is
  'The reason the reporter picked. The plan does not name a stored list.';

comment on column private.reports.evidence is
  'Up to 20 messages picked by the reporter, text and type only.';

comment on column private.reports.chat_id is
  'The chat the report came from. Empty for a profile report.';

create index reports_reporter_id_idx on private.reports (reporter_id);

create index reports_reported_id_idx on private.reports (reported_id);

create index reports_chat_id_idx on private.reports (chat_id);

insert into storage.buckets (id, name, public)
values
  ('media', 'media', false),
  ('avatars', 'avatars', false);

alter table private.media_objects enable row level security;
alter table private.media_grants enable row level security;
alter table private.account_events enable row level security;
alter table private.push_jobs enable row level security;
alter table private.reports enable row level security;

revoke all on table private.media_objects from public, anon, authenticated, service_role;
revoke all on table private.media_grants from public, anon, authenticated, service_role;
revoke all on table private.account_events from public, anon, authenticated, service_role;
revoke all on table private.push_jobs from public, anon, authenticated, service_role;
revoke all on table private.reports from public, anon, authenticated, service_role;

revoke all on function private.media_objects_require_uploader()
  from public, anon, authenticated, service_role;
revoke all on function private.push_jobs_merge_unsent()
  from public, anon, authenticated, service_role;
revoke all on function private.reports_require_parties()
  from public, anon, authenticated, service_role;
