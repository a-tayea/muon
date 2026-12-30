-- Generated from the delivery-rule matrix.
-- Do not edit by hand. Run supabase/tests/generate_delivery_rule_test.ps1.
-- Circle state, hold class, discarded state, and for removal the earlier
-- content cases: none, delivered, still waiting, and in the same batch.

begin;

\ir harness.psql

select plan(86);

select has_function(
  'private',
  'delivery_can_be_handed_over',
  array['uuid', 'bigint', 'bigint[]'],
  'the delivery rule is one server-side function'
);

select ok(
  not has_function_privilege(
    'authenticated',
    'private.delivery_can_be_handed_over(uuid, bigint, bigint[])',
    'EXECUTE'
  ),
  'a signed-in user cannot execute the delivery rule'
);

select ok(
  (
    select p.prosecdef
      and p.proconfig @> array['search_path=""']
    from pg_proc p
    join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'private'
      and p.proname = 'delivery_can_be_handed_over'
  ),
  'the delivery rule is elevated and uses an empty search path'
);

create function tests.delivery_rule_fixture()
returns jsonb
language sql
immutable
set search_path = ''
as $$
  select $fixture$
{
    "cases":  [
                  {
                      "circle_state":  "none",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "none, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "none, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "none, content, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "none, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "none, removal, kept, earlier none",
                      "expected":  true
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "none, removal, kept, earlier delivered",
                      "expected":  true
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "none, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "none, removal, kept, earlier same_batch",
                      "expected":  true
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "none, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "none, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "none, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "none",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "none, removal, discarded, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "available, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "available, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "available, content, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "available, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "available, removal, kept, earlier none",
                      "expected":  true
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "available, removal, kept, earlier delivered",
                      "expected":  true
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "available, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "available, removal, kept, earlier same_batch",
                      "expected":  true
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "available, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "available, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "available, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "available",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "available, removal, discarded, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "quiet, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "quiet, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "quiet, content, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "quiet, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "quiet, removal, kept, earlier none",
                      "expected":  true
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "quiet, removal, kept, earlier delivered",
                      "expected":  true
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "quiet, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "quiet, removal, kept, earlier same_batch",
                      "expected":  true
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "quiet, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "quiet, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "quiet, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "quiet",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "quiet, removal, discarded, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "catch_up_released, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "catch_up_released, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "catch_up_released, content, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "catch_up_released, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "catch_up_released, removal, kept, earlier none",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "catch_up_released, removal, kept, earlier delivered",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "catch_up_released, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "catch_up_released, removal, kept, earlier same_batch",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "catch_up_released, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "catch_up_released, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "catch_up_released, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_released",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "catch_up_released, removal, discarded, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "catch_up_unreleased, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "catch_up_unreleased, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "catch_up_unreleased, content, kept",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "catch_up_unreleased, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "catch_up_unreleased, removal, kept, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "catch_up_unreleased, removal, kept, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "catch_up_unreleased, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "catch_up_unreleased, removal, kept, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "catch_up_unreleased, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "catch_up_unreleased, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "catch_up_unreleased, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "catch_up_unreleased",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "catch_up_unreleased, removal, discarded, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "never_held",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "dnd, never_held, kept",
                      "expected":  true
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "never_held",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "dnd, never_held, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "content",
                      "discarded":  false,
                      "earlier":  "n_a",
                      "name":  "dnd, content, kept",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "content",
                      "discarded":  true,
                      "earlier":  "n_a",
                      "name":  "dnd, content, discarded",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "none",
                      "name":  "dnd, removal, kept, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "delivered",
                      "name":  "dnd, removal, kept, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "waiting",
                      "name":  "dnd, removal, kept, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  false,
                      "earlier":  "same_batch",
                      "name":  "dnd, removal, kept, earlier same_batch",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "none",
                      "name":  "dnd, removal, discarded, earlier none",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "delivered",
                      "name":  "dnd, removal, discarded, earlier delivered",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "waiting",
                      "name":  "dnd, removal, discarded, earlier waiting",
                      "expected":  false
                  },
                  {
                      "circle_state":  "dnd",
                      "hold_class":  "removal",
                      "discarded":  true,
                      "earlier":  "same_batch",
                      "name":  "dnd, removal, discarded, earlier same_batch",
                      "expected":  false
                  }
              ]
}
$fixture$::jsonb;
$$;

select is(
  jsonb_array_length(tests.delivery_rule_fixture() -> 'cases'),
  72,
  'the generated test contains every matrix case'
);

insert into private.accounts (
  id, username, display_name, time_zone, identity_key, status
) values
  (
    '00000000-0000-4000-8000-000000000081',
    'deliverone',
    'Deliver One',
    'Africa/Cairo',
    '\x01',
    'active'
  ),
  (
    '00000000-0000-4000-8000-000000000082',
    'delivertwo',
    'Deliver Two',
    'America/New_York',
    '\x02',
    'active'
  );

insert into private.circles (
  id, account_id, is_main, private_data, allow_voice, allow_image, allow_file
) values
  (
    '00000000-0000-4000-8000-0000000000e1',
    '00000000-0000-4000-8000-000000000081',
    true,
    '\x10',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000e2',
    '00000000-0000-4000-8000-000000000081',
    false,
    '\x11',
    true,
    true,
    true
  ),
  (
    '00000000-0000-4000-8000-0000000000e3',
    '00000000-0000-4000-8000-000000000082',
    true,
    '\x12',
    true,
    true,
    true
  );

insert into private.chats (
  id, kind, direct_low, direct_high, crypto_group_id, current_epoch
) values
  (
    '00000000-0000-4000-8000-0000000000c8',
    'group',
    null,
    null,
    '\x21',
    0
  ),
  (
    '00000000-0000-4000-8000-0000000000c9',
    'direct',
    '00000000-0000-4000-8000-000000000081',
    '00000000-0000-4000-8000-000000000082',
    '\x22',
    0
  );

insert into private.group_details (
  chat_id, name, allow_voice, allow_image, allow_file
) values (
  '00000000-0000-4000-8000-0000000000c8',
  'Delivery Group',
  true,
  true,
  true
);

insert into private.chat_members (
  chat_id, member_tag, account_id, role, circle_id, state
) values
  (
    '00000000-0000-4000-8000-0000000000c8',
    '00000000-0000-4000-8000-0000000000a1',
    '00000000-0000-4000-8000-000000000081',
    'admin',
    '00000000-0000-4000-8000-0000000000e1',
    'active'
  ),
  (
    '00000000-0000-4000-8000-0000000000c8',
    '00000000-0000-4000-8000-0000000000a2',
    '00000000-0000-4000-8000-000000000082',
    'member',
    '00000000-0000-4000-8000-0000000000e3',
    'active'
  ),
  (
    '00000000-0000-4000-8000-0000000000c9',
    '00000000-0000-4000-8000-0000000000a3',
    '00000000-0000-4000-8000-000000000081',
    'member',
    null,
    'active'
  ),
  (
    '00000000-0000-4000-8000-0000000000c9',
    '00000000-0000-4000-8000-0000000000a4',
    '00000000-0000-4000-8000-000000000082',
    'member',
    null,
    'active'
  );

create function tests.insert_delivery(
  p_chat_id uuid,
  p_hold_class text,
  p_discarded boolean
)
returns bigint
language plpgsql
set search_path = ''
as $$
declare
  v_seq bigint;
  v_label text;
begin
  v_label := case p_hold_class
    when 'content' then 'text'
    when 'never_held' then 'welcome'
    else 'key_change'
  end;

  insert into private.messages (
    id, chat_id, sender_tag, label, generation, epoch, ciphertext
  ) values (
    pg_catalog.gen_random_uuid(),
    p_chat_id,
    '00000000-0000-4000-8000-0000000000a2',
    v_label,
    1,
    0,
    '\x31'
  )
  returning seq into v_seq;

  insert into private.deliveries (
    recipient_id,
    seq,
    chat_id,
    hold_class,
    expires_at,
    discarded_at,
    discard_circle_id
  ) values (
    '00000000-0000-4000-8000-000000000081',
    v_seq,
    p_chat_id,
    p_hold_class,
    pg_catalog.now() + interval '90 days',
    case when p_discarded then pg_catalog.now() else null end,
    case
      when p_discarded then '00000000-0000-4000-8000-0000000000e1'::uuid
      else null
    end
  );

  return v_seq;
end;
$$;

create function tests.apply_delivery_rule_case(c jsonb)
returns boolean
language plpgsql
set search_path = ''
as $$
declare
  v_circle_state text := c ->> 'circle_state';
  v_hold_class text := c ->> 'hold_class';
  v_discarded boolean := (c ->> 'discarded')::boolean;
  v_earlier text := c ->> 'earlier';
  v_chat_id uuid;
  v_earlier_seq bigint;
  v_seq bigint;
  v_batch bigint[] := '{}'::bigint[];
  v_mode text;
  v_released bigint := 0;
begin
  delete from private.messages
  where chat_id in (
    '00000000-0000-4000-8000-0000000000c8',
    '00000000-0000-4000-8000-0000000000c9'
  );

  delete from private.contacts
  where owner_id = '00000000-0000-4000-8000-000000000081'
    and contact_id = '00000000-0000-4000-8000-000000000082';

  update private.chat_members
  set left_at = null
  where chat_id = '00000000-0000-4000-8000-0000000000c8'
    and account_id = '00000000-0000-4000-8000-000000000081';

  if v_circle_state = 'none' then
    v_chat_id := '00000000-0000-4000-8000-0000000000c9';
  else
    v_chat_id := '00000000-0000-4000-8000-0000000000c8';
    v_mode := case v_circle_state
      when 'catch_up_released' then 'catch_up'
      when 'catch_up_unreleased' then 'catch_up'
      else v_circle_state
    end;
  end if;

  if v_hold_class = 'removal' and v_earlier <> 'none' then
    v_earlier_seq := tests.insert_delivery(v_chat_id, 'content', false);
    if v_earlier = 'delivered' then
      delete from private.deliveries
      where recipient_id = '00000000-0000-4000-8000-000000000081'
        and seq = v_earlier_seq;
    end if;
  end if;

  v_seq := tests.insert_delivery(v_chat_id, v_hold_class, v_discarded);

  if v_circle_state <> 'none' then
    if v_circle_state = 'catch_up_released' then
      v_released := v_seq;
    end if;
    update private.circle_modes
    set
      effective_mode = v_mode,
      released_through = v_released
    where circle_id = '00000000-0000-4000-8000-0000000000e1';
  end if;

  if v_earlier = 'same_batch' then
    v_batch := array[v_earlier_seq];
  end if;

  return private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    v_seq,
    v_batch
  );
end;
$$;

select is(
  tests.apply_delivery_rule_case(c),
  (c ->> 'expected')::boolean,
  c ->> 'name'
)
from jsonb_array_elements(tests.delivery_rule_fixture() -> 'cases') as c;

-- Circle lookup and a few edges the matrix does not name.

update private.circle_modes
set effective_mode = 'dnd', released_through = 0
where circle_id = '00000000-0000-4000-8000-0000000000e1';

update private.chat_members
set left_at = now()
where chat_id = '00000000-0000-4000-8000-0000000000c8'
  and account_id = '00000000-0000-4000-8000-000000000081';

do $$
begin
  perform set_config(
    'tests.departed_seq',
    tests.insert_delivery(
      '00000000-0000-4000-8000-0000000000c8',
      'content',
      false
    )::text,
    true
  );
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.departed_seq')::bigint
  ),
  false,
  'a departed group member still uses chat_members.circle_id'
);

update private.chat_members
set left_at = null
where chat_id = '00000000-0000-4000-8000-0000000000c8'
  and account_id = '00000000-0000-4000-8000-000000000081';

delete from private.messages
where chat_id = '00000000-0000-4000-8000-0000000000c8';

do $$
begin
  perform set_config(
    'tests.stranger_seq',
    tests.insert_delivery(
      '00000000-0000-4000-8000-0000000000c9',
      'content',
      false
    )::text,
    true
  );
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.stranger_seq')::bigint
  ),
  true,
  'a direct chat with no contacts row has no circle'
);

insert into private.contacts (owner_id, contact_id, circle_id)
values (
  '00000000-0000-4000-8000-000000000082',
  '00000000-0000-4000-8000-000000000081',
  '00000000-0000-4000-8000-0000000000e3'
);

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    (
      select d.seq
      from private.deliveries d
      where d.recipient_id = '00000000-0000-4000-8000-000000000081'
        and d.chat_id = '00000000-0000-4000-8000-0000000000c9'
    )
  ),
  true,
  'the other person filing the recipient does not create a circle'
);

insert into private.contacts (owner_id, contact_id, circle_id)
values (
  '00000000-0000-4000-8000-000000000081',
  '00000000-0000-4000-8000-000000000082',
  '00000000-0000-4000-8000-0000000000e1'
);

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    (
      select d.seq
      from private.deliveries d
      where d.recipient_id = '00000000-0000-4000-8000-000000000081'
        and d.chat_id = '00000000-0000-4000-8000-0000000000c9'
    )
  ),
  false,
  'direct delivery uses the recipient contacts row for the other person'
);

delete from private.contacts
where owner_id = '00000000-0000-4000-8000-000000000081';

delete from private.messages
where chat_id = '00000000-0000-4000-8000-0000000000c9';

update private.circle_modes
set effective_mode = 'catch_up', released_through = 0
where circle_id = '00000000-0000-4000-8000-0000000000e1';

do $$
declare
  v_seq bigint;
begin
  v_seq := tests.insert_delivery(
    '00000000-0000-4000-8000-0000000000c8',
    'content',
    false
  );
  update private.circle_modes
  set released_through = v_seq
  where circle_id = '00000000-0000-4000-8000-0000000000e1';
  perform set_config('tests.catch_up_seq', v_seq::text, true);
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.catch_up_seq')::bigint
  ),
  true,
  'catch-up opens a message whose seq equals released_through'
);

do $$
begin
  perform set_config(
    'tests.catch_up_held_seq',
    tests.insert_delivery(
      '00000000-0000-4000-8000-0000000000c8',
      'content',
      false
    )::text,
    true
  );
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.catch_up_held_seq')::bigint
  ),
  false,
  'catch-up holds a message whose seq is above released_through'
);

delete from private.messages
where chat_id = '00000000-0000-4000-8000-0000000000c8';

update private.circle_modes
set effective_mode = 'available', released_through = 0
where circle_id = '00000000-0000-4000-8000-0000000000e1';

do $$
declare
  v_never bigint;
  v_removal bigint;
begin
  v_never := tests.insert_delivery(
    '00000000-0000-4000-8000-0000000000c8',
    'never_held',
    false
  );
  v_removal := tests.insert_delivery(
    '00000000-0000-4000-8000-0000000000c8',
    'removal',
    false
  );
  perform set_config('tests.removal_seq', v_removal::text, true);
  perform set_config('tests.never_seq', v_never::text, true);
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.removal_seq')::bigint
  ),
  true,
  'an earlier never_held delivery does not block a removal'
);

delete from private.messages
where chat_id = '00000000-0000-4000-8000-0000000000c8';

do $$
declare
  v_earlier bigint;
  v_removal bigint;
begin
  v_earlier := tests.insert_delivery(
    '00000000-0000-4000-8000-0000000000c8',
    'content',
    true
  );
  v_removal := tests.insert_delivery(
    '00000000-0000-4000-8000-0000000000c8',
    'removal',
    false
  );
  perform set_config('tests.discarded_earlier_seq', v_earlier::text, true);
  perform set_config('tests.removal_after_discard_seq', v_removal::text, true);
end;
$$;

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    current_setting('tests.removal_after_discard_seq')::bigint,
    array[current_setting('tests.discarded_earlier_seq')::bigint]
  ),
  false,
  'a discarded earlier content delivery still blocks removal even if listed in the batch'
);

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    0
  ),
  false,
  'a missing delivery is not handed over'
);

select is(
  private.delivery_can_be_handed_over(
    '00000000-0000-4000-8000-000000000081',
    0,
    null
  ),
  false,
  'a missing delivery stays refused when the batch is null'
);

select * from finish();
rollback;