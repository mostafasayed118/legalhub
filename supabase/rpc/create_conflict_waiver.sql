-- rpc/create_conflict_waiver.sql — audited waiver request (NOT APPLIED;
-- repo-side only, migration 38)
-- Source of truth: lib/features/conflicts/domain/conflict_waiver.dart
-- (ConflictWaiverDraft) + supabase/rpc/list_conflict_waivers.sql gates.
-- Backout: rpc/_down.sql / migrations/38_conflict_waivers.down.sql.
--
-- Gates, in order:
--   - the caller must be an ACTIVE MEMBER of p_organization_id;
--   - entity/reference/practice area/justification are trimmed and must be
--     non-empty within the table CHECK bounds (mirrors the CHECKs).
--
-- The insert stamps requested_by = auth.uid() and status 'under_review'.
-- The audit row carries a fixed redacted summary — never the entity name,
-- reference, or justification (contract §8).

create or replace function public.create_conflict_waiver(
  p_organization_id uuid,
  p_entity_name     text,
  p_reference       text,
  p_practice_area   text,
  p_justification   text,
  p_urgent          boolean
) returns setof public.conflict_waivers
language plpgsql security definer set search_path = public as $$
declare
  v_id uuid;
begin
  if not public.is_active_member(p_organization_id) then
    raise exception 'permission denied';
  end if;

  if p_entity_name is null or length(trim(p_entity_name)) < 1
     or length(trim(p_entity_name)) > 200 then
    raise exception 'waiver entity name is required (max 200 characters)'
      using errcode = 'check_violation';
  end if;

  if p_reference is null or length(trim(p_reference)) < 1
     or length(trim(p_reference)) > 100 then
    raise exception 'waiver reference is required (max 100 characters)'
      using errcode = 'check_violation';
  end if;

  if p_practice_area is null or length(trim(p_practice_area)) < 1
     or length(trim(p_practice_area)) > 120 then
    raise exception 'waiver practice area is required (max 120 characters)'
      using errcode = 'check_violation';
  end if;

  if p_justification is null or length(trim(p_justification)) < 1
     or length(trim(p_justification)) > 4000 then
    raise exception 'waiver justification is required (max 4000 characters)'
      using errcode = 'check_violation';
  end if;

  insert into public.conflict_waivers
    (organization_id, entity_name, reference, practice_area,
     justification, urgent, status, requested_by)
  values
    (p_organization_id, trim(p_entity_name), trim(p_reference),
     trim(p_practice_area), trim(p_justification),
     coalesce(p_urgent, false), 'under_review', auth.uid())
  returning id into v_id;

  perform public.write_audit(
    'conflict_waiver:create', 'allowed',
    p_organization_id  => p_organization_id,
    p_resource_type    => 'conflict_waiver',
    p_resource_id      => v_id,
    p_redacted_summary => 'conflict waiver requested'
  );

  return query select w.* from public.conflict_waivers w where w.id = v_id;
end;
$$;

revoke execute on function public.create_conflict_waiver(uuid, text, text, text, text, boolean) from public, anon;
grant execute on function public.create_conflict_waiver(uuid, text, text, text, text, boolean) to authenticated;
