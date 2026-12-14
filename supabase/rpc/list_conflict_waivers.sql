-- rpc/list_conflict_waivers.sql — org-scoped waiver listing (NOT APPLIED;
-- repo-side only, migration 38)
-- Source of truth: lib/features/conflicts/domain/conflict_waiver.dart.
-- Backout: rpc/_down.sql / migrations/38_conflict_waivers.down.sql.
--
-- READ-ONLY. Gates: an ACTIVE membership in p_organization_id (membership
-- is re-derived server-side, never inferred from the argument), and each
-- row must pass the participant rule: requester or partner. Results are
-- newest first; id is the deterministic tie-break. Bounded (the P1.3
-- pattern): p_limit/p_offset default to 200/0 and are clamped server-side
-- to 1..500 and >= 0.

create or replace function public.list_conflict_waivers(
  p_organization_id uuid,
  p_limit           int default 200,
  p_offset          int default 0
) returns setof public.conflict_waivers
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_active_member(p_organization_id) then
    raise exception 'permission denied';
  end if;

  p_limit  := least(greatest(coalesce(p_limit, 200), 1), 500);
  p_offset := greatest(coalesce(p_offset, 0), 0);

  return query
    select w.*
      from public.conflict_waivers w
     where w.organization_id = p_organization_id
       and (
         w.requested_by = auth.uid()
         or public.has_org_role(w.organization_id, 'partner')
       )
     order by w.created_at desc, w.id desc
     limit p_limit offset p_offset;
end;
$$;

drop function if exists public.list_conflict_waivers(uuid);

revoke execute on function public.list_conflict_waivers(uuid, int, int) from public, anon;
grant execute on function public.list_conflict_waivers(uuid, int, int) to authenticated;
