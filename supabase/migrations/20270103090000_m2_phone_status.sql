-- M2-13 Session changes.
--
-- A phone that has signed in asks how it stands before it offers to create an
-- account. The answer is about the caller's own account only, and nothing is
-- written, so asking from a second phone leaves the first one as it was.

create function private.phone_status(p_device_id uuid)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_user uuid;
begin
  v_user := private.require_signed_in_user();

  if not exists (select 1 from private.accounts a where a.id = v_user) then
    return 'no_account';
  end if;

  if exists (
    select 1
    from private.devices d
    where d.id = p_device_id
      and d.account_id = v_user
      and d.state = 'active'
  ) then
    return 'active';
  end if;

  return 'not_active';
end;
$$;

comment on function private.phone_status(uuid) is
  'Returns no_account, active or not_active for the signed-in user and this phone.';

create function public.phone_status(p_device_id uuid)
returns text
language sql
security definer
set search_path = ''
as $$
  select private.phone_status(p_device_id);
$$;

revoke all on function private.phone_status(uuid)
  from public, anon, authenticated, service_role;
revoke all on function public.phone_status(uuid)
  from public, anon, authenticated, service_role;

grant execute on function public.phone_status(uuid) to authenticated;
