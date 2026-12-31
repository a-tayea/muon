-- Circles, current modes, schedules, and catch-up release times.
--
-- circles is unique on (id, account_id). circle_modes, mode_schedules, and
-- catch_up_times store account_id as well and reference both columns, so a
-- row cannot be filed under another person's circle. The phone stores only
-- circle_id because that database already belongs to one account.
--
-- One partial unique index allows only one main circle per account. The main
-- circle cannot be deleted. Catch-up cannot be on, as an override or as an
-- enabled schedule, unless the circle has at least one release time.
--
-- Mode calculation always uses the zone name. PostgreSQL's default local-to-
-- UTC conversion is not enough: a skipped local time is moved forward by the
-- gap length, and a repeated local time uses the second occurrence. This
-- migration converts a skipped local time to the next valid time, and a
-- repeated local time to the first occurrence.
--
-- Row level security is enabled with no policies, and is not forced, so
-- elevated functions that own these tables can still read every row.

create table private.circles (
  id uuid primary key,
  account_id uuid not null references private.accounts (id) on delete cascade,
  is_main boolean not null,
  private_data bytea not null,
  bio text,
  photo_path text,
  photo_public boolean not null default false,
  show_phone boolean not null default false,
  show_last_seen boolean not null default false,
  show_typing boolean not null default false,
  show_read_receipts boolean not null default false,
  show_hold_until boolean not null default false,
  allow_voice boolean not null,
  allow_image boolean not null,
  allow_file boolean not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint circles_id_account_id_key unique (id, account_id),
  constraint circles_bio_length check (
    bio is null or char_length(bio) <= 200
  )
);

comment on table private.circles is
  'One row per circle. Name, colour, icon, order and auto-download choices stay in private_data.';

create index circles_account_id_idx on private.circles (account_id);

create unique index circles_one_main_per_account
  on private.circles (account_id)
  where is_main;

create table private.circle_modes (
  circle_id uuid primary key,
  account_id uuid not null,
  effective_mode text not null,
  override_mode text,
  override_ends_at timestamptz,
  next_change_at timestamptz,
  released_through bigint not null default 0,
  updated_at timestamptz not null default now(),
  constraint circle_modes_circle_account_fkey
    foreign key (circle_id, account_id)
    references private.circles (id, account_id)
    on delete cascade,
  constraint circle_modes_effective_mode_check check (
    effective_mode in ('available', 'quiet', 'catch_up', 'dnd')
  ),
  constraint circle_modes_override_mode_check check (
    override_mode is null
    or override_mode in ('available', 'quiet', 'catch_up', 'dnd')
  ),
  constraint circle_modes_override_end_needs_mode check (
    override_ends_at is null or override_mode is not null
  ),
  constraint circle_modes_released_through_nonnegative check (
    released_through >= 0
  )
);

comment on table private.circle_modes is
  'Exactly one current-mode row per circle. Other code reads effective_mode.';

create index circle_modes_account_id_idx on private.circle_modes (account_id);

create index circle_modes_circle_id_account_id_idx
  on private.circle_modes (circle_id, account_id);

create index circle_modes_next_change_at_idx
  on private.circle_modes (next_change_at)
  where next_change_at is not null;

create table private.mode_schedules (
  id uuid primary key,
  circle_id uuid not null,
  account_id uuid not null,
  mode text not null,
  days smallint not null,
  starts_at time not null,
  ends_at time not null,
  enabled boolean not null,
  constraint mode_schedules_circle_account_fkey
    foreign key (circle_id, account_id)
    references private.circles (id, account_id)
    on delete cascade,
  constraint mode_schedules_mode_check check (
    mode in ('quiet', 'catch_up', 'dnd')
  ),
  constraint mode_schedules_days_check check (days between 1 and 127),
  constraint mode_schedules_starts_at_minute check (
    starts_at >= time '00:00'
    and starts_at < time '24:00'
    and starts_at = date_trunc('minute', starts_at)::time
  ),
  constraint mode_schedules_ends_at_minute check (
    ends_at >= time '00:00'
    and ends_at < time '24:00'
    and ends_at = date_trunc('minute', ends_at)::time
  ),
  constraint mode_schedules_window_check check (starts_at <> ends_at)
);

comment on table private.mode_schedules is
  'Repeating local-time windows. End earlier than start crosses midnight and belongs to the start day.';

create index mode_schedules_circle_id_account_id_idx
  on private.mode_schedules (circle_id, account_id);

create index mode_schedules_account_id_idx
  on private.mode_schedules (account_id);

create table private.catch_up_times (
  id uuid primary key,
  circle_id uuid not null,
  account_id uuid not null,
  days smallint not null,
  release_at time not null,
  constraint catch_up_times_circle_account_fkey
    foreign key (circle_id, account_id)
    references private.circles (id, account_id)
    on delete cascade,
  constraint catch_up_times_days_check check (days between 1 and 127),
  constraint catch_up_times_release_at_minute check (
    release_at >= time '00:00'
    and release_at < time '24:00'
    and release_at = date_trunc('minute', release_at)::time
  )
);

comment on table private.catch_up_times is
  'Local times when Catch-up releases held messages.';

create index catch_up_times_circle_id_account_id_idx
  on private.catch_up_times (circle_id, account_id);

create index catch_up_times_account_id_idx
  on private.catch_up_times (account_id);

create function private.circles_before_delete()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if current_setting('private.deleting_account_id', true)
       is distinct from old.account_id::text
     and exists (
       select 1
       from private.accounts a
       where a.id = old.account_id
     )
     and (
       old.is_main
       or not exists (
         select 1
         from private.circles c
         where c.account_id = old.account_id
           and c.id <> old.id
       )
     ) then
    raise exception 'the main circle cannot be deleted'
      using errcode = '23514';
  end if;

  perform pg_catalog.set_config('private.deleting_circle_id', old.id::text, true);

  -- Catch-up must be off before child rows cascade away, otherwise the
  -- last release time cannot be removed while catch-up is still on.
  update private.circle_modes
  set
    override_mode = null,
    override_ends_at = null
  where circle_id = old.id;

  update private.mode_schedules
  set enabled = false
  where circle_id = old.id
    and mode = 'catch_up';

  return old;
end;
$$;

create trigger circles_before_delete
before delete on private.circles
for each row
execute function private.circles_before_delete();

create function private.circles_create_mode_row()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  insert into private.circle_modes (
    circle_id,
    account_id,
    effective_mode
  ) values (
    new.id,
    new.account_id,
    'available'
  );
  return new;
end;
$$;

create trigger circles_create_mode_row
after insert on private.circles
for each row
execute function private.circles_create_mode_row();

create function private.circle_modes_refuse_delete()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if current_setting('private.deleting_circle_id', true)
       is distinct from old.circle_id::text
     and exists (
       select 1
       from private.circles c
       where c.id = old.circle_id
     ) then
    raise exception 'a circle must keep its mode row'
      using errcode = '23514';
  end if;
  return old;
end;
$$;

create trigger circle_modes_refuse_delete
before delete on private.circle_modes
for each row
execute function private.circle_modes_refuse_delete();

create function private.accounts_delete_circles()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  -- Account deletion may remove the main circle. The flag lasts for this
  -- transaction only, and circle deletes still refuse a main circle otherwise.
  perform pg_catalog.set_config('private.deleting_account_id', old.id::text, true);
  delete from private.circles
  where account_id = old.id;
  perform pg_catalog.set_config('private.deleting_account_id', '', true);
  perform pg_catalog.set_config('private.deleting_circle_id', '', true);
  return old;
end;
$$;

create trigger accounts_delete_circles
before delete on private.accounts
for each row
execute function private.accounts_delete_circles();

create function private.circles_require_one_main()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  v_account_id uuid;
begin
  v_account_id := coalesce(new.account_id, old.account_id);

  if not exists (
    select 1
    from private.accounts a
    where a.id = v_account_id
  ) then
    return null;
  end if;

  if exists (
    select 1
    from private.circles c
    where c.account_id = v_account_id
  ) and not exists (
    select 1
    from private.circles c
    where c.account_id = v_account_id
      and c.is_main
  ) then
    raise exception 'an account with circles must have one main circle'
      using errcode = '23514';
  end if;

  return null;
end;
$$;

create constraint trigger circles_require_one_main
after insert or update or delete on private.circles
deferrable initially deferred
for each row
execute function private.circles_require_one_main();

create function private.circle_catch_up_missing_release(p_circle_id uuid)
returns boolean
language sql
stable
set search_path = ''
as $$
  select
    exists (
      select 1
      from private.circles c
      where c.id = p_circle_id
    )
    and (
      exists (
        select 1
        from private.circle_modes m
        where m.circle_id = p_circle_id
          and m.override_mode = 'catch_up'
      )
      or exists (
        select 1
        from private.mode_schedules s
        where s.circle_id = p_circle_id
          and s.mode = 'catch_up'
          and s.enabled
      )
    )
    and not exists (
      select 1
      from private.catch_up_times t
      where t.circle_id = p_circle_id
    );
$$;

create function private.catch_up_requires_release_time()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if tg_op <> 'INSERT'
     and private.circle_catch_up_missing_release(old.circle_id) then
    raise exception 'catch-up needs at least one release time'
      using errcode = '23514';
  end if;

  if tg_op <> 'DELETE'
     and private.circle_catch_up_missing_release(new.circle_id) then
    raise exception 'catch-up needs at least one release time'
      using errcode = '23514';
  end if;

  return null;
end;
$$;

create constraint trigger circle_modes_catch_up_requires_release_time
after insert or update on private.circle_modes
for each row
execute function private.catch_up_requires_release_time();

create constraint trigger mode_schedules_catch_up_requires_release_time
after insert or update or delete on private.mode_schedules
for each row
execute function private.catch_up_requires_release_time();

create constraint trigger catch_up_times_catch_up_requires_release_time
after insert or update or delete on private.catch_up_times
for each row
execute function private.catch_up_requires_release_time();

create type private.mode_calculation as (
  effective_mode text,
  next_change_at timestamptz
);

create function private.local_time_exists(
  p_time_zone text,
  p_local timestamp
)
returns boolean
language sql
stable
set search_path = ''
as $$
  select (p_local at time zone p_time_zone) at time zone p_time_zone = p_local;
$$;

comment on function private.local_time_exists(text, timestamp) is
  'True when this civil time occurs in the zone. Skipped clock-change times return false.';

create function private.instant_for_local(
  p_time_zone text,
  p_local timestamp
)
returns timestamptz
language plpgsql
stable
set search_path = ''
as $$
declare
  v_center timestamptz;
  v_probe timestamptz;
  v_first timestamptz;
  v_local timestamp;
  v_step integer;
begin
  if p_time_zone is null or p_local is null then
    raise exception 'time zone and local time are required'
      using errcode = '22004';
  end if;

  if private.local_time_exists(p_time_zone, p_local) then
    v_center := p_local at time zone p_time_zone;
    v_first := v_center;
    -- A repeated local time uses the first occurrence. Search a window
    -- around PostgreSQL's default conversion, which prefers the second.
    for v_step in -180..180 loop
      v_probe := v_center + pg_catalog.make_interval(mins => v_step);
      if (v_probe at time zone p_time_zone) = p_local
         and v_probe < v_first then
        v_first := v_probe;
      end if;
    end loop;
    return v_first;
  end if;

  -- A skipped local time moves to the next valid time.
  v_local := p_local;
  for v_step in 1..2880 loop
    v_local := v_local + interval '1 minute';
    if private.local_time_exists(p_time_zone, v_local) then
      return private.instant_for_local(p_time_zone, v_local);
    end if;
  end loop;

  raise exception 'no valid instant for % in %', p_local, p_time_zone
    using errcode = '22023';
end;
$$;

comment on function private.instant_for_local(text, timestamp) is
  'Converts a civil time in a named zone. Skipped times move forward; repeated times use the first occurrence.';

create function private.mode_strictness(p_mode text)
returns integer
language sql
immutable
set search_path = ''
as $$
  select case p_mode
    when 'available' then 0
    when 'quiet' then 1
    when 'catch_up' then 2
    when 'dnd' then 3
    else null
  end;
$$;

create function private.weekday_included(p_days integer, p_day date)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select (p_days & (1 << (pg_catalog.date_part('isodow', p_day)::integer - 1))) <> 0;
$$;

create function private.calculate_mode(
  p_now timestamptz,
  p_time_zone text,
  p_override_mode text,
  p_override_ends_at timestamptz,
  p_schedules jsonb,
  p_catch_up_times jsonb
)
returns private.mode_calculation
language plpgsql
stable
set search_path = ''
as $$
declare
  v_now timestamptz;
  v_local_now timestamp;
  v_local_date date;
  v_override_active boolean;
  v_effective text;
  v_next timestamptz;
  v_day date;
  v_day_offset integer;
  v_schedule jsonb;
  v_catch jsonb;
  v_start timestamptz;
  v_end timestamptz;
  v_end_day date;
  v_starts time;
  v_ends time;
  v_release time;
  v_days integer;
  v_mode text;
  v_candidate timestamptz;
  v_result private.mode_calculation;
begin
  if p_now is null or p_time_zone is null then
    raise exception 'now and time zone are required'
      using errcode = '22004';
  end if;

  if not exists (
    select 1
    from pg_catalog.pg_timezone_names
    where name = p_time_zone
  ) then
    raise exception 'time zone must be a name Postgres knows'
      using errcode = '22023';
  end if;

  v_now := p_now;
  v_local_now := v_now at time zone p_time_zone;
  v_local_date := v_local_now::date;
  v_override_active := p_override_mode is not null
    and (
      p_override_ends_at is null
      or v_now < p_override_ends_at
    );

  if v_override_active then
    v_effective := p_override_mode;
  else
    v_effective := 'available';
    for v_schedule in
      select value
      from pg_catalog.jsonb_array_elements(coalesce(p_schedules, '[]'::jsonb))
    loop
      if coalesce((v_schedule ->> 'enabled')::boolean, false) is not true then
        continue;
      end if;

      v_days := (v_schedule ->> 'days')::integer;
      v_starts := (v_schedule ->> 'starts_at')::time;
      v_ends := (v_schedule ->> 'ends_at')::time;
      v_mode := v_schedule ->> 'mode';

      for v_day_offset in -1..0 loop
        v_day := v_local_date + v_day_offset;
        if not private.weekday_included(v_days, v_day) then
          continue;
        end if;

        v_start := private.instant_for_local(
          p_time_zone,
          v_day + v_starts
        );
        v_end_day := case
          when v_ends < v_starts then v_day + 1
          else v_day
        end;
        v_end := private.instant_for_local(
          p_time_zone,
          v_end_day + v_ends
        );

        if v_now >= v_start and v_now < v_end
           and private.mode_strictness(v_mode)
             > private.mode_strictness(v_effective) then
          v_effective := v_mode;
        end if;
      end loop;
    end loop;
  end if;

  if v_override_active and p_override_ends_at is not null
     and p_override_ends_at > v_now then
    v_next := p_override_ends_at;
  end if;

  for v_day_offset in -1..8 loop
    v_day := v_local_date + v_day_offset;

    for v_schedule in
      select value
      from pg_catalog.jsonb_array_elements(coalesce(p_schedules, '[]'::jsonb))
    loop
      if coalesce((v_schedule ->> 'enabled')::boolean, false) is not true then
        continue;
      end if;

      v_days := (v_schedule ->> 'days')::integer;
      if not private.weekday_included(v_days, v_day) then
        continue;
      end if;

      v_starts := (v_schedule ->> 'starts_at')::time;
      v_ends := (v_schedule ->> 'ends_at')::time;
      v_start := private.instant_for_local(p_time_zone, v_day + v_starts);
      v_end_day := case
        when v_ends < v_starts then v_day + 1
        else v_day
      end;
      v_end := private.instant_for_local(p_time_zone, v_end_day + v_ends);

      if v_start > v_now and (v_next is null or v_start < v_next) then
        v_next := v_start;
      end if;
      if v_end > v_now and (v_next is null or v_end < v_next) then
        v_next := v_end;
      end if;
    end loop;

    if v_day_offset < 0 then
      continue;
    end if;

    for v_catch in
      select value
      from pg_catalog.jsonb_array_elements(coalesce(p_catch_up_times, '[]'::jsonb))
    loop
      v_days := (v_catch ->> 'days')::integer;
      if not private.weekday_included(v_days, v_day) then
        continue;
      end if;

      v_release := (v_catch ->> 'release_at')::time;
      v_candidate := private.instant_for_local(
        p_time_zone,
        v_day + v_release
      );
      if v_candidate > v_now and (v_next is null or v_candidate < v_next) then
        v_next := v_candidate;
      end if;
    end loop;
  end loop;

  v_result.effective_mode := v_effective;
  v_result.next_change_at := v_next;
  return v_result;
end;
$$;

comment on function private.calculate_mode(timestamptz, text, text, timestamptz, jsonb, jsonb) is
  'Effective mode and next_change_at from section 4. Override wins; otherwise the strictest active schedule.';

create function private.recalculate_circle_mode(
  p_circle_id uuid,
  p_now timestamptz default now()
)
returns private.mode_calculation
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_zone text;
  v_override text;
  v_override_ends timestamptz;
  v_schedules jsonb;
  v_catch jsonb;
  v_result private.mode_calculation;
begin
  select a.time_zone, m.override_mode, m.override_ends_at
    into v_zone, v_override, v_override_ends
  from private.circle_modes m
  join private.circles c on c.id = m.circle_id
  join private.accounts a on a.id = c.account_id
  where m.circle_id = p_circle_id;

  if v_zone is null then
    raise exception 'circle mode row is missing'
      using errcode = 'P0001';
  end if;

  select coalesce(
    pg_catalog.jsonb_agg(
      pg_catalog.jsonb_build_object(
        'id', s.id,
        'circle_id', s.circle_id,
        'mode', s.mode,
        'days', s.days,
        'starts_at', to_char(s.starts_at, 'HH24:MI'),
        'ends_at', to_char(s.ends_at, 'HH24:MI'),
        'enabled', s.enabled
      )
      order by s.id
    ),
    '[]'::jsonb
  )
    into v_schedules
  from private.mode_schedules s
  where s.circle_id = p_circle_id;

  select coalesce(
    pg_catalog.jsonb_agg(
      pg_catalog.jsonb_build_object(
        'id', t.id,
        'circle_id', t.circle_id,
        'days', t.days,
        'release_at', to_char(t.release_at, 'HH24:MI')
      )
      order by t.id
    ),
    '[]'::jsonb
  )
    into v_catch
  from private.catch_up_times t
  where t.circle_id = p_circle_id;

  v_result := private.calculate_mode(
    p_now,
    v_zone,
    v_override,
    v_override_ends,
    v_schedules,
    v_catch
  );

  update private.circle_modes
  set
    effective_mode = v_result.effective_mode,
    next_change_at = v_result.next_change_at,
    updated_at = p_now
  where circle_id = p_circle_id;

  return v_result;
end;
$$;

comment on function private.recalculate_circle_mode(uuid, timestamptz) is
  'Reads one circle and writes the calculated effective_mode and next_change_at.';

alter table private.circles enable row level security;
alter table private.circle_modes enable row level security;
alter table private.mode_schedules enable row level security;
alter table private.catch_up_times enable row level security;

revoke all on table private.circles from public, anon, authenticated, service_role;
revoke all on table private.circle_modes from public, anon, authenticated, service_role;
revoke all on table private.mode_schedules from public, anon, authenticated, service_role;
revoke all on table private.catch_up_times from public, anon, authenticated, service_role;

revoke all on function private.circles_before_delete()
  from public, anon, authenticated, service_role;
revoke all on function private.circles_create_mode_row()
  from public, anon, authenticated, service_role;
revoke all on function private.circle_modes_refuse_delete()
  from public, anon, authenticated, service_role;
revoke all on function private.accounts_delete_circles()
  from public, anon, authenticated, service_role;
revoke all on function private.circles_require_one_main()
  from public, anon, authenticated, service_role;
revoke all on function private.circle_catch_up_missing_release(uuid)
  from public, anon, authenticated, service_role;
revoke all on function private.catch_up_requires_release_time()
  from public, anon, authenticated, service_role;
revoke all on function private.local_time_exists(text, timestamp)
  from public, anon, authenticated, service_role;
revoke all on function private.instant_for_local(text, timestamp)
  from public, anon, authenticated, service_role;
revoke all on function private.mode_strictness(text)
  from public, anon, authenticated, service_role;
revoke all on function private.weekday_included(integer, date)
  from public, anon, authenticated, service_role;
revoke all on function private.calculate_mode(timestamptz, text, text, timestamptz, jsonb, jsonb)
  from public, anon, authenticated, service_role;
revoke all on function private.recalculate_circle_mode(uuid, timestamptz)
  from public, anon, authenticated, service_role;

revoke all on type private.mode_calculation
  from public, anon, authenticated, service_role;
