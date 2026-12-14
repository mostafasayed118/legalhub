-- policies/conflict_waivers.sql — participant-scoped waiver read policy
-- (NOT APPLIED — repo-side only, migration 38)
-- Source of truth: lib/features/conflicts/domain/conflict_waiver.dart +
-- supabase/migrations/38_conflict_waivers.sql.
--
-- SELECT: a conflict_waivers row is readable iff the reader holds an ACTIVE
-- membership in the waiver's organization AND is the requester or a partner
-- of that organization. The list surface goes through
-- list_conflict_waivers, which re-asserts the same participant gate
-- server-side.
--
-- No INSERT/UPDATE/DELETE policy: mutations are RPC-only (spec §1 principle
-- 1). Requesting requires an active membership; deciding is partner-only.

drop policy if exists conflict_waivers_select_participant on public.conflict_waivers;

create policy conflict_waivers_select_participant on public.conflict_waivers
  for select
  using (
    public.is_active_member(organization_id)
    and (
      requested_by = auth.uid()
      or public.has_org_role(organization_id, 'partner')
    )
  );
