-- Shared caller check and rate limiter.
--
-- Both functions run with elevated rights, use an empty search path, and
-- check the signed-in user before reading private tables. The app does not
-- call them directly, so execute stays revoked. Later public wrappers call
-- the private function that performs the work, and that function calls
-- require_active_account first.
--
-- A rate-limit action is an app_limits name. The window comes from the name:
-- per minute, per hour, or per day, in UTC. The first-day resend cap uses a
-- UTC day. Typing uses the separate typing_interval_seconds value. An empty
-- target is the account-wide bucket. A non-empty target is a separate bucket,
-- for per-person limits. p_amount is the count to add, 1 unless the limit is
-- measured in bytes.
--
-- Over the limit, the function raises rate_limited and puts the retry time
-- in the error detail. The refused call does not increase the count.

create table private.rate_limits (
  account_id uuid not null references private.accounts (id) on delete cascade,
  action text not null,
  target text not null default '',
  window_start timestamptz not null,
  count bigint not null,
  primary key (account_id, action, target, window_start),
  constraint rate_limits_action_present check (action <> ''),
  constraint rate_limits_count_nonnegative check (count >= 0)
);

comment on table private.rate_limits is
  'Per-account counters. target is empty when the limit is not per person.';

alter table private.rate_limits enable row level security;

revoke all on table private.rate_limits from public, anon, authenticated, service_role;

create function private.require_active_account(p_device_id uuid)
returns private.accounts
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
  v_account private.accounts;
  v_device_account uuid;
  v_device_state text;
begin
  v_user := auth.uid();
  if v_user is null then
    raise exception 'not_signed_in'
      using errcode = 'P0001';
  end if;

  select d.account_id, d.state
    into v_device_account, v_device_state
  from private.devices d
  where d.id = p_device_id;

  if v_device_account is distinct from v_user
     or v_device_state is distinct from 'active' then
    raise exception 'device_not_active'
      using errcode = 'P0001';
  end if;

  select a.*
    into v_account
  from private.accounts a
  where a.id = v_user;

  if v_account.id is null
     or v_account.status is distinct from 'active' then
    raise exception 'account_not_active'
      using errcode = 'P0001';
  end if;

  return v_account;
end;
$$;

comment on function private.require_active_account(uuid) is
  'Returns the signed-in account when this phone is active and the account is active.';

create function private.enforce_rate_limit(
  p_account_id uuid,
  p_action text,
  p_target text default '',
  p_amount bigint default 1
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
  v_target text;
  v_limit bigint;
  v_seconds bigint;
  v_window interval;
  v_window_start timestamptz;
  v_retry_at timestamptz;
  v_count bigint;
  v_now timestamptz;
begin
  v_user := auth.uid();
  if v_user is null then
    raise exception 'not_signed_in'
      using errcode = 'P0001';
  end if;

  if p_account_id is distinct from v_user then
    raise exception 'account_not_active'
      using errcode = 'P0001';
  end if;

  if p_action is null or p_action = '' or p_amount is null or p_amount < 1 then
    raise exception 'unknown_rate_limit'
      using errcode = 'P0001';
  end if;

  v_target := coalesce(p_target, '');
  v_now := now();

  select l.value
    into v_limit
  from private.app_limits l
  where l.name = p_action;

  if v_limit is null or p_action = 'assistant_per_app_per_day' then
    raise exception 'unknown_rate_limit'
      using errcode = 'P0001';
  end if;

  if p_action = 'typing_signals_per_interval' then
    select l.value
      into v_seconds
    from private.app_limits l
    where l.name = 'typing_interval_seconds';

    if v_seconds is null or v_seconds < 1 then
      raise exception 'unknown_rate_limit'
        using errcode = 'P0001';
    end if;

    v_window := make_interval(secs => v_seconds);
    v_window_start := to_timestamp(
      floor(extract(epoch from v_now) / v_seconds) * v_seconds
    );
  elsif p_action like '%\_per\_minute' escape '\' then
    v_window := interval '1 minute';
    v_window_start := date_trunc('minute', v_now at time zone 'UTC') at time zone 'UTC';
  elsif p_action like '%\_per\_hour' escape '\' then
    v_window := interval '1 hour';
    v_window_start := date_trunc('hour', v_now at time zone 'UTC') at time zone 'UTC';
  elsif p_action like '%\_per\_day' escape '\'
     or p_action = 'resend_requests_new_phone_first_day' then
    v_window := interval '1 day';
    v_window_start := date_trunc('day', v_now at time zone 'UTC') at time zone 'UTC';
  else
    raise exception 'unknown_rate_limit'
      using errcode = 'P0001';
  end if;

  v_retry_at := v_window_start + v_window;

  if p_amount > v_limit then
    raise exception 'rate_limited'
      using errcode = 'P0001',
            detail = to_char(v_retry_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"');
  end if;

  insert into private.rate_limits (
    account_id,
    action,
    target,
    window_start,
    count
  ) values (
    p_account_id,
    p_action,
    v_target,
    v_window_start,
    p_amount
  )
  on conflict (account_id, action, target, window_start)
  do update set count = private.rate_limits.count + excluded.count
  where private.rate_limits.count + excluded.count <= v_limit
  returning count into v_count;

  if v_count is null then
    raise exception 'rate_limited'
      using errcode = 'P0001',
            detail = to_char(v_retry_at at time zone 'UTC', 'YYYY-MM-DD"T"HH24:MI:SS"Z"');
  end if;
end;
$$;

comment on function private.enforce_rate_limit(uuid, text, text, bigint) is
  'Adds p_amount to the signed-in account counter and raises rate_limited with the retry time.';

revoke all on function private.require_active_account(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.enforce_rate_limit(uuid, text, text, bigint)
  from public, anon, authenticated, service_role;
