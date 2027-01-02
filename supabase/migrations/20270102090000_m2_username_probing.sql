-- Limit username probing.
--
-- check_username and create_account both say whether a username exists.
-- A counter in a table is not enough to limit them: it is rolled back when the
-- request fails, and the caller can make it fail after the answer is known.
-- create_account raises username_taken itself, and the Data API also lets a
-- caller cast or filter a result, so that the request errors, with the answer
-- in the message.
--
-- So the answers are also counted in sequences, which are never rolled back.
-- A sequence's value is hours since 1970 * 1000000 + answers given in that
-- hour.
--
-- There are 1024 of them, and a hash of the user ID picks one. Users who hash
-- to the same one share its cap. That keeps the number of database objects
-- fixed: a sequence per user would grow without end, and a backup locks every
-- one at once.
--
-- The charge is inside username_is_unavailable, which every path that looks a
-- name up goes through. Anything added later that answers the same question,
-- such as a username change or a search, must call it, or charge the same way.
--
-- The cap per hour is username_searches_per_hour plus 10 tries for signing up.
-- The search limit itself is still counted in rate_limits.

do $$
declare
  v_name text;
begin
  for i in 0..1023 loop
    v_name := 'username_attempts_' || i;
    execute pg_catalog.format('create sequence private.%I', v_name);
    execute pg_catalog.format(
      'revoke all on sequence private.%I from public, anon, authenticated, service_role',
      v_name
    );
  end loop;
end;
$$;

create function private.username_attempt_sequence(p_user uuid)
returns regclass
language sql
stable
set search_path = ''
as $$
  -- The cast fails if the sequence is missing, so nobody is told anything.
  select (
    'private.username_attempts_' ||
    (pg_catalog.hashtextextended(p_user::text, 0) & 1023)
  )::regclass;
$$;

comment on function private.username_attempt_sequence(uuid) is
  'The sequence that counts a user''s username answers. Shared by the users who hash to it.';

create function private.charge_username_attempt()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  -- Tries for signing up, on top of the search limit.
  c_sign_up_tries constant bigint := 10;
  -- Keeps the hour and the count apart in one number.
  c_hour constant bigint := 1000000;
  v_sequence regclass;
  v_limit bigint;
  v_window_start timestamptz;
  v_base bigint;
  v_value bigint;
begin
  v_sequence := private.username_attempt_sequence(
    private.require_signed_in_user()
  );

  select l.value + c_sign_up_tries
    into v_limit
  from private.app_limits l
  where l.name = 'username_searches_per_hour';

  if v_limit is null then
    raise exception 'unknown_rate_limit'
      using errcode = 'P0001';
  end if;

  -- One at a time for each sequence, so a new hour is started only once.
  perform pg_catalog.pg_advisory_xact_lock(
    pg_catalog.hashtext('username_attempts'),
    v_sequence::oid::integer
  );

  v_window_start := pg_catalog.date_trunc(
    'hour',
    pg_catalog.clock_timestamp() at time zone 'UTC'
  ) at time zone 'UTC';
  v_base := (extract(epoch from v_window_start)::bigint / 3600) * c_hour;

  -- Both fail in a read-only transaction, so a GET request gets no answer.
  v_value := pg_catalog.nextval(v_sequence);
  if v_value <= v_base then
    v_value := pg_catalog.setval(v_sequence, v_base + 1);
  end if;

  if v_value - v_base > v_limit then
    raise exception 'rate_limited'
      using errcode = 'P0001',
            detail = pg_catalog.to_char(
              (v_window_start + interval '1 hour') at time zone 'UTC',
              'YYYY-MM-DD"T"HH24:MI:SS"Z"'
            );
  end if;
end;
$$;

comment on function private.charge_username_attempt() is
  'Counts one username answer for the signed-in user in a way no rollback undoes, and raises rate_limited with the retry time over the cap.';

create or replace function private.username_is_unavailable(p_username text)
returns boolean
language plpgsql
volatile
set search_path = ''
as $$
begin
  -- Before the lookup, so that nothing is learnt over the cap.
  perform private.charge_username_attempt();

  return exists (
    select 1
    from private.accounts a
    where pg_catalog.lower(a.username) = pg_catalog.lower(p_username)
  )
  or exists (
    select 1
    from private.reserved_usernames r
    where pg_catalog.lower(r.username) = pg_catalog.lower(p_username)
      and (r.reserved_until is null or r.reserved_until > pg_catalog.now())
  );
end;
$$;

comment on function private.username_is_unavailable(text) is
  'True when the username is taken, ignoring case, or reserved forever or until a future time. Each call is charged with charge_username_attempt.';

revoke all on function private.username_attempt_sequence(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.charge_username_attempt()
  from public, anon, authenticated, service_role;
revoke all on function private.username_is_unavailable(text)
  from public, anon, authenticated, service_role;
