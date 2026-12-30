-- The delivery rule.
--
-- One function decides whether a waiting delivery may be handed over. Later
-- fetch, send, release and push-check code call this function and do not
-- repeat the circle lookup, the open check, or the hold-class rules.
--
-- Step 1 finds the recipient's circle: a group uses chat_members.circle_id
-- even after leaving; a direct chat uses the recipient's contacts row for
-- the other person, and no row means no circle.
-- Step 2 decides whether that circle is open for this seq. Catch-up is open
-- only when seq is at or below released_through.
-- Step 3 applies hold_class. never_held is always handed over. content is
-- handed over when the circle is open. removal is handed over when the
-- circle is open and every earlier content delivery for this person in this
-- chat is already delivered or in the same batch. A discarded delivery is
-- never handed over.
--
-- p_batch_seqs is the set of queue numbers being handed over together.
-- Callers pass that batch; they do not decide the earlier-content rule
-- themselves. An earlier content seq counts as in the batch only when this
-- same function would also hand that earlier delivery over.

create function private.delivery_can_be_handed_over(
  p_recipient_id uuid,
  p_seq bigint,
  p_batch_seqs bigint[] default '{}'::bigint[]
)
returns boolean
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  v_chat_id uuid;
  v_hold_class text;
  v_discarded_at timestamptz;
  v_kind text;
  v_other_id uuid;
  v_circle_id uuid;
  v_mode text;
  v_released_through bigint;
  v_open boolean;
  v_batch bigint[];
  v_earlier_seq bigint;
begin
  if p_recipient_id is null or p_seq is null then
    return false;
  end if;

  v_batch := coalesce(p_batch_seqs, '{}'::bigint[]);

  select d.chat_id, d.hold_class, d.discarded_at
    into v_chat_id, v_hold_class, v_discarded_at
  from private.deliveries d
  where d.recipient_id = p_recipient_id
    and d.seq = p_seq;

  if v_chat_id is null then
    return false;
  end if;

  if v_discarded_at is not null then
    return false;
  end if;

  select c.kind,
         case
           when c.direct_low = p_recipient_id then c.direct_high
           when c.direct_high = p_recipient_id then c.direct_low
           else null
         end
    into v_kind, v_other_id
  from private.chats c
  where c.id = v_chat_id;

  if v_kind = 'group' then
    select m.circle_id
      into v_circle_id
    from private.chat_members m
    where m.chat_id = v_chat_id
      and m.account_id = p_recipient_id
    order by (m.left_at is null) desc, m.joined_at desc
    limit 1;

    if v_circle_id is null then
      return false;
    end if;
  elsif v_kind = 'direct' then
    if v_other_id is null then
      return false;
    end if;

    select ct.circle_id
      into v_circle_id
    from private.contacts ct
    where ct.owner_id = p_recipient_id
      and ct.contact_id = v_other_id;
  else
    return false;
  end if;

  if v_circle_id is null then
    v_open := true;
  else
    select m.effective_mode, m.released_through
      into v_mode, v_released_through
    from private.circle_modes m
    where m.circle_id = v_circle_id;

    if v_mode is null then
      return false;
    end if;

    v_open := case v_mode
      when 'available' then true
      when 'quiet' then true
      when 'catch_up' then p_seq <= v_released_through
      when 'dnd' then false
      else false
    end;
  end if;

  if v_hold_class = 'never_held' then
    return true;
  end if;

  if v_hold_class = 'content' then
    return v_open;
  end if;

  if v_hold_class = 'removal' then
    if not v_open then
      return false;
    end if;

    for v_earlier_seq in
      select e.seq
      from private.deliveries e
      where e.recipient_id = p_recipient_id
        and e.chat_id = v_chat_id
        and e.hold_class = 'content'
        and e.seq < p_seq
      order by e.seq
    loop
      if not (v_earlier_seq = any (v_batch)) then
        return false;
      end if;

      if not private.delivery_can_be_handed_over(
        p_recipient_id,
        v_earlier_seq,
        v_batch
      ) then
        return false;
      end if;
    end loop;

    return true;
  end if;

  return false;
end;
$$;

comment on function private.delivery_can_be_handed_over(uuid, bigint, bigint[]) is
  'The delivery rule. True when this waiting delivery may be handed over now. p_batch_seqs is the batch being handed over together.';

revoke all on function private.delivery_can_be_handed_over(uuid, bigint, bigint[])
  from public, anon, authenticated, service_role;
