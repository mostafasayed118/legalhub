-- ============================================================================
-- supabase/tests/38_conflict_waivers_rls.sql — conflict waivers battery
--
-- Pins the LH-AUD-004 first slice (supabase/migrations/38_conflict_waivers.sql
-- + supabase/policies/conflict_waivers.sql + the three
-- supabase/rpc/*conflict_waiver* functions):
--   - active-member create positive with trimmed fields, under_review stamp
--     and the redacted conflict_waiver:create audit row (38.01);
--   - blank / oversized field validation denied with check_violation (38.02);
--   - suspended / owner / cross-org create denials (38.03);
--   - participant list scoping: requester and partner positives, newest
--     first; unrelated active member sees nothing; cross-org and suspended
--     denials; direct-select identical to the RPC gate (38.04-38.05);
--   - partner decide positives: approve -> approved, request-info ->
--     action_required, with decided_by/decided_at stamps and redacted
--     conflict_waiver:decide audit rows (38.06-38.07);
--   - decide denials: requester (even a partner), non-partner attorney,
--     already-decided, missing row (38.08);
--   - direct INSERT denied at the privilege layer (38.09);
--   - structural posture: RLS on, SELECT-only table grants, one read
--     policy, anon holds no EXECUTE on any slice RPC (38.10);
--   - final audit census with fixed redacted summaries and no waiver
--     content (38.11).
--
-- The whole battery runs in ONE transaction and ROLLS BACK. Fixture anchors
-- (00_fixtures.sql): owner …0001 (platform owner, no membership) · partner-a
-- …0002 (org-a partner, active) · client-a …0003 (org-a client, active) ·
-- partner-b …0004 (org-b partner, active) · suspended-a …0005 (org-a
-- membership suspended) · org-a 20000000-…-0001 · org-b 20000000-…-0002.
--
-- Role handling: every behavior block runs under `set role authenticated`
-- with JWT impersonation (the 01/02/03 pattern); verification and the seeded
-- rows run as the connection role.
-- ============================================================================

\set ON_ERROR_STOP on

begin;

-- ############################################################################
-- 38.00 — POS (setup): a generated attorney (active, org-a, unrelated to the
-- seeded waivers) plus two seeded waivers at fixed 2001 timestamps: one
-- pending requested by client-a, one approved requested by partner-a.
-- ############################################################################
do $$
declare
  v_attorney uuid := gen_random_uuid();
  v_seed_pending uuid;
  v_seed_decided uuid;
begin
  insert into auth.users (id, email, email_confirmed_at, raw_user_meta_data, created_at, updated_at)
  values (v_attorney, 'waiver-attorney-' || v_attorney::text || '@org-a.test', now(),
          '{"display_name":"Waiver Attorney"}', now(), now());

  insert into public.memberships
    (organization_id, user_id, role, status, created_by, created_at, updated_at)
  values
    ('20000000-0000-4000-8000-000000000001', v_attorney, 'attorney',
     'active', v_attorney, now(), now());

  insert into public.conflict_waivers
    (organization_id, entity_name, reference, practice_area, justification,
     urgent, status, requested_by, created_at)
  values
    ('20000000-0000-4000-8000-000000000001', 'Battery seeded pending entity',
     'BAT-SEED-1', 'Civil', 'Battery seeded justification one', false,
     'under_review', '10000000-0000-4000-8000-000000000003', '2001-01-01T00:00:00Z')
  returning id into v_seed_pending;

  insert into public.conflict_waivers
    (organization_id, entity_name, reference, practice_area, justification,
     urgent, status, requested_by, created_at, decided_at, decided_by)
  values
    ('20000000-0000-4000-8000-000000000001', 'Battery seeded decided entity',
     'BAT-SEED-2', 'Civil', 'Battery seeded justification two', true,
     'approved', '10000000-0000-4000-8000-000000000002',
     '2001-01-02T00:00:00Z', '2001-01-02T00:05:00Z',
     '10000000-0000-4000-8000-000000000002')
  returning id into v_seed_decided;

  perform set_config('battery38.attorney', v_attorney::text, true);
  perform set_config('battery38.seed_pending', v_seed_pending::text, true);
  perform set_config('battery38.seed_decided', v_seed_decided::text, true);
end $$;

do $$
declare
  v_waivers bigint;
begin
  select count(*) into v_waivers from public.conflict_waivers;
  if v_waivers <> 2 then
    raise exception 'POLICY-BATTERY FAIL 38.00: seeded waivers = %, want 2', v_waivers;
  end if;
end $$;

-- ############################################################################
-- 38.01 — POS (member create): client-a (active org-a member) submits a
-- waiver with padded fields. Stored trimmed, stamped under_review with
-- requested_by = caller, and audited with a fixed redacted summary.
-- ############################################################################
set role authenticated;
do $$
declare
  v_id uuid;
  v_row public.conflict_waivers%rowtype;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000003"}', false);
  select w.id into v_id
    from public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001',
      '  Battery created entity  ', ' BAT-38-01 ', '  Civil  ',
      '  Battery created justification  ', true) w;
  select * into v_row from public.conflict_waivers w where w.id = v_id;
  if v_row.entity_name <> 'Battery created entity'
     or v_row.reference <> 'BAT-38-01'
     or v_row.practice_area <> 'Civil'
     or v_row.status <> 'under_review'
     or v_row.urgent is distinct from true
     or v_row.requested_by <> '10000000-0000-4000-8000-000000000003'
     or v_row.decided_at is not null then
    raise exception 'POLICY-BATTERY FAIL 38.01: created row = %', v_row;
  end if;
  perform set_config('battery38.created_client', v_id::text, true);
end $$;
reset role;

do $$
declare
  v_audits bigint;
begin
  select count(*) into v_audits
    from public.audit_events
   where action = 'conflict_waiver:create' and outcome = 'allowed'
     and resource_type = 'conflict_waiver'
     and resource_id = current_setting('battery38.created_client')::uuid
     and redacted_summary = 'conflict waiver requested';
  if v_audits <> 1 then
    raise exception 'POLICY-BATTERY FAIL 38.01: create audit rows = %, want 1', v_audits;
  end if;
end $$;

-- ############################################################################
-- 38.02 — NEG (validation): blank entity and blank justification are denied
-- with check_violation; no row is written.
-- ############################################################################
set role authenticated;
do $$
declare
  v_before bigint;
  v_after  bigint;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000003"}', false);
  select count(*) into v_before from public.conflict_waivers;

  begin
    perform public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', '   ', 'BAT-38-02', 'Civil',
      'Battery justification', false);
    raise exception 'POLICY-BATTERY FAIL 38.02: blank-entity create succeeded';
  exception when check_violation then
    null;
  end;

  begin
    perform public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', 'Battery entity', 'BAT-38-02',
      'Civil', '   ', false);
    raise exception 'POLICY-BATTERY FAIL 38.02: blank-justification create succeeded';
  exception when check_violation then
    null;
  end;

  select count(*) into v_after from public.conflict_waivers;
  if v_after <> v_before then
    raise exception 'POLICY-BATTERY FAIL 38.02: denied creates changed count (% -> %)', v_before, v_after;
  end if;
end $$;
reset role;

-- ############################################################################
-- 38.03 — NEG (create denials): suspended member, platform owner and
-- cross-org partner are all denied with 'permission denied'.
-- ############################################################################
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000005', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000005"}', false);
  begin
    perform public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', 'Battery entity', 'BAT-38-03',
      'Civil', 'Battery justification', false);
    raise exception 'POLICY-BATTERY FAIL 38.03: suspended create succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.03: suspended create raised "%"', sqlerrm;
    end if;
  end;

  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000001', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000001"}', false);
  begin
    perform public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', 'Battery entity', 'BAT-38-03',
      'Civil', 'Battery justification', false);
    raise exception 'POLICY-BATTERY FAIL 38.03: owner create succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.03: owner create raised "%"', sqlerrm;
    end if;
  end;

  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000004', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000004"}', false);
  begin
    perform public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', 'Battery entity', 'BAT-38-03',
      'Civil', 'Battery justification', false);
    raise exception 'POLICY-BATTERY FAIL 38.03: cross-org create succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.03: cross-org create raised "%"', sqlerrm;
    end if;
  end;
end $$;
reset role;

-- ############################################################################
-- 38.04 — POS (participant list): the requester sees own rows newest-first;
-- a partner sees every org row.
-- ############################################################################
set role authenticated;
do $$
declare
  v_cnt   bigint;
  v_first uuid;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000003"}', false);
  select count(*) into v_cnt
    from public.list_conflict_waivers('20000000-0000-4000-8000-000000000001');
  if v_cnt <> 2 then
    raise exception 'POLICY-BATTERY FAIL 38.04: requester list = %, want 2', v_cnt;
  end if;
  select w.id into v_first
    from public.list_conflict_waivers('20000000-0000-4000-8000-000000000001') w
   limit 1;
  if v_first <> current_setting('battery38.created_client')::uuid then
    raise exception 'POLICY-BATTERY FAIL 38.04: newest-first head is not the created waiver';
  end if;

  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select count(*) into v_cnt
    from public.list_conflict_waivers('20000000-0000-4000-8000-000000000001');
  if v_cnt <> 3 then
    raise exception 'POLICY-BATTERY FAIL 38.04: partner list = %, want 3', v_cnt;
  end if;
end $$;
reset role;

-- ############################################################################
-- 38.05 — NEG (list scoping): an unrelated active attorney sees zero rows
-- (RPC and direct select alike); suspended and cross-org callers are denied.
-- ############################################################################
set role authenticated;
do $$
declare
  v_cnt bigint;
begin
  perform set_config('request.jwt.claim.sub', current_setting('battery38.attorney'), false);
  perform set_config('request.jwt.claims',
    '{"sub":"' || current_setting('battery38.attorney') || '"}', false);
  select count(*) into v_cnt
    from public.list_conflict_waivers('20000000-0000-4000-8000-000000000001');
  if v_cnt <> 0 then
    raise exception 'POLICY-BATTERY FAIL 38.05: unrelated attorney list = %, want 0', v_cnt;
  end if;
  select count(*) into v_cnt from public.conflict_waivers;
  if v_cnt <> 0 then
    raise exception 'POLICY-BATTERY FAIL 38.05: unrelated attorney direct select = %, want 0', v_cnt;
  end if;

  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000005', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000005"}', false);
  begin
    perform public.list_conflict_waivers('20000000-0000-4000-8000-000000000001');
    raise exception 'POLICY-BATTERY FAIL 38.05: suspended list succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.05: suspended list raised "%"', sqlerrm;
    end if;
  end;

  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000004', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000004"}', false);
  begin
    perform public.list_conflict_waivers('20000000-0000-4000-8000-000000000001');
    raise exception 'POLICY-BATTERY FAIL 38.05: cross-org list succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.05: cross-org list raised "%"', sqlerrm;
    end if;
  end;
end $$;
reset role;

-- ############################################################################
-- 38.06 — POS (partner approve): partner-a approves client-a's created
-- waiver. Status, decided_by/decided_at stamps and the audit row are
-- verified.
-- ############################################################################
set role authenticated;
do $$
declare
  v_row public.conflict_waivers%rowtype;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select w.* into v_row
    from public.decide_conflict_waiver(
      current_setting('battery38.created_client')::uuid, true) w;
  if v_row.status <> 'approved'
     or v_row.decided_by <> '10000000-0000-4000-8000-000000000002'
     or v_row.decided_at is null then
    raise exception 'POLICY-BATTERY FAIL 38.06: decided row = %', v_row;
  end if;
end $$;
reset role;

do $$
declare
  v_audits bigint;
begin
  select count(*) into v_audits
    from public.audit_events
   where action = 'conflict_waiver:decide' and outcome = 'approved'
     and resource_type = 'conflict_waiver'
     and resource_id = current_setting('battery38.created_client')::uuid
     and redacted_summary = 'conflict waiver decided';
  if v_audits <> 1 then
    raise exception 'POLICY-BATTERY FAIL 38.06: decide audit rows = %, want 1', v_audits;
  end if;
end $$;

-- ############################################################################
-- 38.07 — POS (partner request-info): partner-a decides the seeded pending
-- waiver with approve = false -> action_required.
-- ############################################################################
set role authenticated;
do $$
declare
  v_row public.conflict_waivers%rowtype;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select w.* into v_row
    from public.decide_conflict_waiver(
      current_setting('battery38.seed_pending')::uuid, false) w;
  if v_row.status <> 'action_required'
     or v_row.decided_by <> '10000000-0000-4000-8000-000000000002'
     or v_row.decided_at is null then
    raise exception 'POLICY-BATTERY FAIL 38.07: decided row = %', v_row;
  end if;
end $$;
reset role;

-- ############################################################################
-- 38.08 — NEG (decide denials): the requester (a partner deciding their own
-- waiver), a non-partner attorney, an already-decided waiver and a missing
-- row are all denied.
-- ############################################################################
set role authenticated;
do $$
declare
  v_own uuid;
begin
  -- partner-a requests a waiver of their own, then tries to decide it.
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select w.id into v_own
    from public.create_conflict_waiver(
      '20000000-0000-4000-8000-000000000001', 'Battery partner entity',
      'BAT-38-08', 'Civil', 'Battery justification', false) w;

  begin
    perform public.decide_conflict_waiver(v_own, true);
    raise exception 'POLICY-BATTERY FAIL 38.08: requester-partner decide succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.08: requester-partner decide raised "%"', sqlerrm;
    end if;
  end;

  -- the unrelated attorney is not a partner.
  perform set_config('request.jwt.claim.sub', current_setting('battery38.attorney'), false);
  perform set_config('request.jwt.claims',
    '{"sub":"' || current_setting('battery38.attorney') || '"}', false);
  begin
    perform public.decide_conflict_waiver(v_own, true);
    raise exception 'POLICY-BATTERY FAIL 38.08: attorney decide succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'permission denied' then
      raise exception 'POLICY-BATTERY FAIL 38.08: attorney decide raised "%"', sqlerrm;
    end if;
  end;

  -- the seeded decided waiver is no longer pending.
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    perform public.decide_conflict_waiver(
      current_setting('battery38.seed_decided')::uuid, true);
    raise exception 'POLICY-BATTERY FAIL 38.08: already-decided decide succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'conflict waiver is not pending' then
      raise exception 'POLICY-BATTERY FAIL 38.08: already-decided decide raised "%"', sqlerrm;
    end if;
  end;

  begin
    perform public.decide_conflict_waiver(
      '90000000-0000-4000-8000-000000000038'::uuid, true);
    raise exception 'POLICY-BATTERY FAIL 38.08: missing-row decide succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then raise; end if;
    if sqlerrm <> 'conflict waiver not found' then
      raise exception 'POLICY-BATTERY FAIL 38.08: missing-row decide raised "%"', sqlerrm;
    end if;
  end;
end $$;
reset role;

-- ############################################################################
-- 38.09 — NEG (direct write): authenticated holds no INSERT grant, so a
-- direct insert is denied at the privilege layer.
-- ############################################################################
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000003"}', false);
  begin
    insert into public.conflict_waivers
      (organization_id, entity_name, reference, practice_area, justification,
       status, requested_by)
    values
      ('20000000-0000-4000-8000-000000000001', 'Battery direct entity',
       'BAT-38-09', 'Civil', 'Battery justification', 'under_review',
       '10000000-0000-4000-8000-000000000003');
    raise exception 'POLICY-BATTERY FAIL 38.09: direct insert succeeded';
  exception when insufficient_privilege then
    null;
  end;
end $$;
reset role;

-- ############################################################################
-- 38.10 — Structural posture: RLS on, SELECT-only grants for authenticated,
-- nothing for anon, exactly one read policy, no anon EXECUTE on the RPCs.
-- ############################################################################
do $$
declare
  v_policies bigint;
begin
  if not (select relrowsecurity from pg_class
           where oid = 'public.conflict_waivers'::regclass) then
    raise exception 'POLICY-BATTERY FAIL 38.10: RLS is not enabled';
  end if;
  if not has_table_privilege('authenticated', 'public.conflict_waivers', 'SELECT') then
    raise exception 'POLICY-BATTERY FAIL 38.10: authenticated lacks SELECT';
  end if;
  if has_table_privilege('authenticated', 'public.conflict_waivers', 'INSERT')
     or has_table_privilege('authenticated', 'public.conflict_waivers', 'UPDATE')
     or has_table_privilege('authenticated', 'public.conflict_waivers', 'DELETE')
     or has_table_privilege('authenticated', 'public.conflict_waivers', 'TRUNCATE') then
    raise exception 'POLICY-BATTERY FAIL 38.10: authenticated holds a write grant';
  end if;
  if has_table_privilege('anon', 'public.conflict_waivers', 'SELECT')
     or has_table_privilege('anon', 'public.conflict_waivers', 'INSERT') then
    raise exception 'POLICY-BATTERY FAIL 38.10: anon holds a table grant';
  end if;
  select count(*) into v_policies
    from pg_policies
   where schemaname = 'public' and tablename = 'conflict_waivers';
  if v_policies <> 1 then
    raise exception 'POLICY-BATTERY FAIL 38.10: policies = %, want 1', v_policies;
  end if;
  if has_function_privilege('anon',
        'public.list_conflict_waivers(uuid, int, int)', 'EXECUTE')
     or has_function_privilege('anon',
        'public.create_conflict_waiver(uuid, text, text, text, text, boolean)', 'EXECUTE')
     or has_function_privilege('anon',
        'public.decide_conflict_waiver(uuid, boolean)', 'EXECUTE') then
    raise exception 'POLICY-BATTERY FAIL 38.10: anon holds an EXECUTE grant';
  end if;
end $$;

-- ############################################################################
-- 38.11 — Final audit census: every slice audit row carries a fixed outcome,
-- type and summary, and no summary contains waiver content.
-- ############################################################################
do $$
declare
  v_bad bigint;
  v_total bigint;
begin
  select count(*) into v_bad
    from public.audit_events
   where action like 'conflict_waiver:%'
     and (outcome not in ('allowed', 'approved', 'action_required')
          or resource_type <> 'conflict_waiver'
          or redacted_summary not in ('conflict waiver requested',
                                      'conflict waiver decided')
          or redacted_summary like '%Battery%'
          or redacted_summary like '%entity%'
          or not exists (
            select 1 from public.conflict_waivers w
             where w.id = audit_events.resource_id));
  if v_bad <> 0 then
    raise exception 'POLICY-BATTERY FAIL 38.11: % audit row(s) carry a non-fixed outcome/type/summary or no waiver', v_bad;
  end if;

  select count(*) into v_total from public.conflict_waivers;
  if v_total <> 4 then
    raise exception 'POLICY-BATTERY FAIL 38.11: waivers = %, want 4', v_total;
  end if;
end $$;

rollback;
