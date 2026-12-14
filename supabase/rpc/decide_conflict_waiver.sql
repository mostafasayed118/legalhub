-- rpc/decide_conflict_waiver.sql — audited waiver decision (NOT APPLIED;
-- repo-side only, migration 38)
-- Source of truth: lib/features/conflicts/domain/conflict_waiver.dart
-- (ConflictWaiverGateway.decide) + supabase/rpc/decide_approval_request.sql
-- gates. Backout: rpc/_down.sql / migrations/38_conflict_waivers.down.sql.
--
-- Gates, in order (the row is locked FOR UPDATE, so concurrent deciders
-- serialize and each sees the latest status):
--   - the waiver must exist ('conflict waiver not found');
--   - it must still be under review ('conflict waiver is not pending');
--   - the caller must be a PARTNER of the waiver's organization;
--   - the caller must never be the requester, even as a partner;
--   - the decision is approve -> 'approved', otherwise 'action_required'
--     (the domain's request-info outcome).
--
-- The status update and the redacted audit row are one transaction. The
-- audit outcome carries the decision value ('approved' or
-- 'action_required'); the summary is fixed and never contains the entity
-- name, reference, or justification (contract §8).

create or replace function public.decide_conflict_waiver(
  p_id      uuid,
  p_approve boolean
) returns setof public.conflict_waivers
language plpgsql security definer set search_path = public as $$
declare
  v_org       uuid;
  v_status    text;
  v_requester uuid;
  v_decision  text;
begin
  select w.organization_id, w.status, w.requested_by
    into v_org, v_status, v_requester
    from public.conflict_waivers w
   where w.id = p_id
     for update;

  if v_org is null then
    raise exception 'conflict waiver not found';
  end if;
  if v_status <> 'under_review' then
    raise exception 'conflict waiver is not pending';
  end if;
  if not public.has_org_role(v_org, 'partner') then
    raise exception 'permission denied';
  end if;
  if v_requester is not null and v_requester = auth.uid() then
    raise exception 'permission denied';
  end if;

  v_decision := case when coalesce(p_approve, false) then 'approved' else 'action_required' end;

  update public.conflict_waivers
     set status        = v_decision,
         decided_by    = auth.uid(),
         decided_at    = now()
   where id = p_id;

  perform public.write_audit(
    'conflict_waiver:decide', v_decision,
    p_organization_id  => v_org,
    p_resource_type    => 'conflict_waiver',
    p_resource_id      => p_id,
    p_redacted_summary => 'conflict waiver decided'
  );

  return query select w.* from public.conflict_waivers w where w.id = p_id;
end;
$$;

revoke execute on function public.decide_conflict_waiver(uuid, boolean) from public, anon;
grant execute on function public.decide_conflict_waiver(uuid, boolean) to authenticated;
