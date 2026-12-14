-- 38_conflict_waivers.sql — conflict-of-interest waivers (LH-AUD-004 first
-- slice; NOT APPLIED — repo-side only, owner applies via the live window)
-- Source of truth: lib/features/conflicts/domain/conflict_waiver.dart
-- (ConflictWaiverGateway: list/find/request/decide) +
-- supabase/policies/conflict_waivers.sql + supabase/rpc/*conflict_waiver*.
--
-- Replaces the fake-only waiver surfaces (the 2026-12-07 demo set) with one
-- persisted table for the first entity, chosen from the wave-2 inventory as
-- the only conflict-governance gateway with real CRUD (the other 17 demo
-- gateways expose a single read-only load()):
--   conflict_waivers — one row per waiver request, org-scoped, lifecycle
--                      under_review -> approved | action_required (the
--                      domain's three WaiverStatus values, server-named).
--
-- Default-deny posture: RLS on, all privileges revoked from anon +
-- authenticated, exactly one narrow SELECT grant. The read policy lives in
-- supabase/policies/conflict_waivers.sql; the three RPCs live in
-- supabase/rpc/{list,create,decide}_conflict_waiver.sql. Writes are
-- RPC-only; reads go through the participant-gated list RPC or the
-- identical SELECT policy.
--
-- Rollback: 38_conflict_waivers.down.sql (same directory).

begin;

create table public.conflict_waivers (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations (id) on delete cascade,
  entity_name     text not null check (length(trim(entity_name)) between 1 and 200),
  reference       text not null check (length(trim(reference)) between 1 and 100),
  practice_area   text not null check (length(trim(practice_area)) between 1 and 120),
  justification   text not null check (length(trim(justification)) between 1 and 4000),
  urgent          boolean not null default false,
  status          text not null default 'under_review'
                    check (status in ('approved', 'under_review', 'action_required')),
  requested_by    uuid not null references auth.users (id) on delete cascade,
  created_at      timestamptz not null default now(),
  decided_at      timestamptz,
  decided_by      uuid references auth.users (id) on delete set null
);

create index conflict_waivers_org_created
  on public.conflict_waivers (organization_id, created_at desc, id desc);
create index conflict_waivers_org_status
  on public.conflict_waivers (organization_id, status);

alter table public.conflict_waivers enable row level security;
revoke all on public.conflict_waivers from anon, authenticated;
grant select on public.conflict_waivers to authenticated;

commit;
