-- Server set-up.
--
-- Tables live in private, which is not a Data API schema. The app will call
-- functions only. public, anon, and authenticated get no rights on private.
-- service_role is included in that revoke: it is the Data API secret key, and
-- it bypasses row level security, so a grant would expose every row.
--
-- Row level security is enabled with no policies. It is not forced. Elevated
-- functions run as the table owner, and forcing row level security would hide
-- every row from those functions.
--
-- New functions are not executable until a migration grants them. Section 1
-- grants execute only to signed-in users, on each function, not by default.
--
-- Sizes use the product rule that 1 MB is 1,000,000 bytes, so 1 KB is 1,000
-- bytes. Voice durations ("about 4.5 hours", "about 55 minutes") explain the
-- byte caps and are not separate limits. "Blocking is never limited" has no
-- number. Design defaults outside the Limits and Rate limits sections are not
-- seeded here.

create schema private;

revoke all on schema private from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema private
  revoke all on tables from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema private
  revoke all on sequences from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema private
  revoke all on routines from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema public
  revoke all on tables from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema public
  revoke all on sequences from public, anon, authenticated, service_role;

alter default privileges for role postgres in schema public
  revoke all on routines from public, anon, authenticated, service_role;

-- A schema-only revoke does not remove the global execute grant to public.
alter default privileges for role postgres
  revoke execute on routines from public, anon, authenticated, service_role;

comment on schema private is
  'Server tables. Not exposed through the Data API.';

create table private.app_limits (
  name text primary key,
  value bigint not null
);

comment on table private.app_limits is
  'Numeric product limits. The unit is part of the name.';

alter table private.app_limits enable row level security;

revoke all on table private.app_limits from public, anon, authenticated, service_role;

insert into private.app_limits (name, value)
values
  -- Limits.
  ('hold_never_available_days', 90),
  ('kept_after_available_days', 30),
  ('max_time_on_server_days', 120),
  ('media_download_days', 30),
  ('old_key_sets_per_chat', 150),
  ('routine_key_changes_per_chat_per_day', 1),
  ('image_or_file_bytes', 10000000),
  ('voice_note_direct_bytes', 49000000),
  ('voice_note_group_bytes', 10000000),
  ('group_member_limit', 25),
  ('text_message_characters', 8000),
  ('text_message_bytes', 32000),
  -- Ciphertext may be 100 KB larger than the plaintext limit.
  ('encrypted_size_allowance_bytes', 100000),
  -- Rate limits. One rule with two numbers has two rows.
  ('messages_per_minute', 60),
  ('messages_per_day', 3000),
  ('messages_to_non_contact_per_person_per_day', 20),
  ('media_upload_files_per_day', 50),
  ('media_upload_bytes_per_day', 100000000),
  ('add_requests_per_day', 20),
  ('add_request_intros_per_day', 10),
  ('username_searches_per_hour', 30),
  ('profile_views_per_hour', 300),
  ('groups_created_per_day', 10),
  ('group_invites_per_day', 30),
  ('invite_links_created_per_day', 10),
  ('invite_link_use_attempts_per_hour', 10),
  ('key_package_claims_per_hour', 30),
  ('key_package_claims_per_person_per_day', 3),
  ('resend_requests_per_hour', 200),
  ('resend_requests_new_phone_first_day', 5000),
  ('mode_changes_per_hour', 60),
  ('reports_per_day', 10),
  -- One typing signal every 5 seconds per chat.
  ('typing_signals_per_interval', 1),
  ('typing_interval_seconds', 5),
  ('assistant_per_person_per_day', 5),
  ('assistant_per_app_per_day', 90);
