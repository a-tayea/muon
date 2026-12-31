-- Fixes from the milestone 1 review.
--
-- 1. Time zones: Postgres also lists fixed offsets such as Etc/GMT+3, and
--    names that are not places. A fixed offset never follows a clock change, so
--    those names are refused. UTC and GMT stay, because a phone can report them.
-- 2. A delivery must be in the same chat as its message. A message or a resend
--    that carries a file must be in the same chat as that file, and a message
--    must have the same label as its file. The database now refuses a mismatch.
-- 3. A push job that used all 5 attempts stays unsent, so it used to absorb
--    every later push for that account. A new push now starts it again. A job
--    that still has attempts left keeps its waiting time.

create or replace function private.accounts_time_zone_known()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.time_zone ~ '^(Etc/)?GMT([+-][0-9]+|0)$'
     or new.time_zone in (
       'EST', 'MST', 'HST', 'Factory', 'localtime', 'posixrules'
     )
     or new.time_zone ~ '^(posix|right)/'
     or not exists (
       select 1
       from pg_catalog.pg_timezone_names
       where name = new.time_zone
     ) then
    raise exception 'time zone must be a named zone, not a fixed offset'
      using errcode = '23514';
  end if;
  return new;
end;
$$;

alter table private.messages
  add constraint messages_seq_chat_id_key unique (seq, chat_id);

alter table private.deliveries
  drop constraint deliveries_seq_fkey,
  add constraint deliveries_seq_fkey
    foreign key (seq, chat_id)
    references private.messages (seq, chat_id)
    on delete cascade;

alter table private.media_objects
  add constraint media_objects_id_chat_id_key unique (id, chat_id),
  add constraint media_objects_id_chat_id_label_key unique (id, chat_id, label);

alter table private.messages
  drop constraint messages_media_id_fkey,
  add constraint messages_media_id_fkey
    foreign key (media_id, chat_id, label)
    references private.media_objects (id, chat_id, label);

alter table private.resend_requests
  drop constraint resend_requests_media_id_fkey,
  add constraint resend_requests_media_id_fkey
    foreign key (media_id, chat_id)
    references private.media_objects (id, chat_id);

create or replace function private.push_jobs_merge_unsent()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_id bigint;
begin
  if new.sent_at is not null then
    return new;
  end if;

  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtextextended(new.account_id::text, 0)
  );

  select p.id
    into v_id
  from private.push_jobs p
  where p.account_id = new.account_id
    and p.sent_at is null
  for update;

  if not found then
    return new;
  end if;

  update private.push_jobs
  set
    attempts = 0,
    next_attempt_at = new.next_attempt_at
  where id = v_id
    and attempts >= 5;

  return null;
end;
$$;

comment on function private.push_jobs_merge_unsent() is
  'A second unsent push for the same account keeps the existing row, and restarts it if its 5 attempts are used up. INSERT RETURNING is empty after a merge.';

comment on function private.enforce_rate_limit(uuid, text, text, bigint) is
  'Adds p_amount to the signed-in account counter and raises rate_limited with the retry time. If the caller raises an error afterwards, the count is rolled back too. To count failed tries, such as a wrong invite token, the caller must return a result instead of raising.';

revoke all on function private.accounts_time_zone_known()
  from public, anon, authenticated, service_role;
revoke all on function private.push_jobs_merge_unsent()
  from public, anon, authenticated, service_role;
