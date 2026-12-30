-- Message queue: messages, deliveries, and resend requests.
--
-- The server is a queue, not an archive. A message is one row plus one
-- delivery row per recipient. messages.id is unique, so the same phone-created
-- ID cannot be stored twice. media_id is required for voice, image and file,
-- and forbidden for every other label. Ciphertext is at most 40,000 bytes for
-- text and media labels, and 64,000 bytes for control labels. Sizes follow
-- the product rule that 1 KB is 1,000 bytes.
--
-- media_id is stored now on messages and resend_requests. The media_objects
-- table arrives in M1-20, which adds those foreign keys. resend_of and
-- resend_requests.original_id have no foreign key, because the original
-- message row may already be gone.
--
-- deliveries.discard_circle_id stores the recipient with the circle and
-- references circles (id, account_id), so a discarded delivery cannot be
-- filed under another person's circle. Only discard_circle_id is set to
-- null when that circle is deleted. The delivery rule in section 7 is M1-19.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.messages (
  seq bigint generated always as identity primary key,
  id uuid not null,
  chat_id uuid not null references private.chats (id) on delete cascade,
  sender_tag uuid not null,
  label text not null,
  generation smallint not null,
  epoch bigint not null,
  ciphertext bytea not null,
  media_id uuid,
  resend_of uuid,
  sent_at timestamptz not null default now(),
  constraint messages_id_key unique (id),
  constraint messages_label_check check (
    label in (
      'text',
      'voice',
      'image',
      'file',
      'control',
      'welcome',
      'key_change'
    )
  ),
  constraint messages_generation_positive check (generation >= 1),
  constraint messages_epoch_nonnegative check (epoch >= 0),
  constraint messages_media_id_check check (
    (
      label in ('voice', 'image', 'file')
      and media_id is not null
    )
    or (
      label in ('text', 'control', 'welcome', 'key_change')
      and media_id is null
    )
  ),
  constraint messages_ciphertext_size_check check (
    (
      label in ('text', 'voice', 'image', 'file')
      and octet_length(ciphertext) <= 40000
    )
    or (
      label in ('control', 'welcome', 'key_change')
      and octet_length(ciphertext) <= 64000
    )
  )
);

comment on table private.messages is
  'One queued message. The same id cannot be stored twice. The row is deleted when no deliveries remain.';

comment on column private.messages.id is
  'Created on the phone. Unique, so a retry cannot insert a second row.';

comment on column private.messages.media_id is
  'Required for voice, image and file. Foreign key to media_objects is added in M1-20.';

comment on column private.messages.resend_of is
  'The original message ID. No foreign key, because that row may already be gone.';

create index messages_chat_id_idx on private.messages (chat_id);

create index messages_media_id_idx on private.messages (media_id);

create table private.deliveries (
  recipient_id uuid not null references private.accounts (id) on delete cascade,
  seq bigint not null references private.messages (seq) on delete cascade,
  chat_id uuid not null references private.chats (id) on delete cascade,
  hold_class text not null,
  available_at timestamptz,
  first_available_at timestamptz,
  expires_at timestamptz not null,
  discarded_at timestamptz,
  discard_circle_id uuid,
  primary key (recipient_id, seq),
  constraint deliveries_hold_class_check check (
    hold_class in ('content', 'never_held', 'removal')
  ),
  constraint deliveries_discard_circle_fkey
    foreign key (discard_circle_id, recipient_id)
    references private.circles (id, account_id)
    on delete set null (discard_circle_id)
);

comment on table private.deliveries is
  'One waiting copy of a message for one recipient. Discarded rows are never handed over.';

comment on column private.deliveries.available_at is
  'Available since. Cleared when a hold starts, set again when it ends.';

comment on column private.deliveries.first_available_at is
  'Set once, never changed. Decides Cancel and the Held status.';

comment on column private.deliveries.discard_circle_id is
  'The recipient''s circle when the delivery was discarded. Set to null if that circle is deleted.';

create index deliveries_chat_id_recipient_id_seq_idx
  on private.deliveries (chat_id, recipient_id, seq);

create index deliveries_seq_idx on private.deliveries (seq);

create index deliveries_expires_at_idx on private.deliveries (expires_at);

create index deliveries_discard_circle_id_recipient_id_idx
  on private.deliveries (discard_circle_id, recipient_id);

create table private.resend_requests (
  original_id uuid not null,
  recipient_id uuid not null references private.accounts (id) on delete cascade,
  chat_id uuid not null references private.chats (id) on delete cascade,
  sender_tag uuid not null,
  media_id uuid,
  attempts smallint not null,
  created_at timestamptz not null default now(),
  primary key (original_id, recipient_id),
  constraint resend_requests_attempts_check check (
    attempts >= 0 and attempts <= 3
  )
);

comment on table private.resend_requests is
  'Open resend for one recipient. original_id has no foreign key, because the original message row may be gone.';

comment on column private.resend_requests.original_id is
  'The original message ID. No foreign key, because that row may already be gone.';

comment on column private.resend_requests.media_id is
  'The resend reuses this file. Foreign key to media_objects is added in M1-20.';

comment on column private.resend_requests.attempts is
  'At most 3.';

create index resend_requests_recipient_id_idx
  on private.resend_requests (recipient_id);

create index resend_requests_chat_id_idx
  on private.resend_requests (chat_id);

create index resend_requests_media_id_idx
  on private.resend_requests (media_id);

alter table private.messages enable row level security;
alter table private.deliveries enable row level security;
alter table private.resend_requests enable row level security;

revoke all on table private.messages from public, anon, authenticated, service_role;
revoke all on table private.deliveries from public, anon, authenticated, service_role;
revoke all on table private.resend_requests from public, anon, authenticated, service_role;
