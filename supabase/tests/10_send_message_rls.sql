-- ============================================================================
-- supabase/tests/10_send_message_rls.sql — audited message-send battery (T3)
-- Source: docs/send_message_gate_review_2026-08-08.md §4 (the function spec
-- + deny rows) + docs/send_message_rpc_plan_2026-08-08.md (D-SM1..D-SM3).
--
-- Proves the audited write path (D-SM1/D-SM2/D-SM3): send_message is now
-- the ONLY message write path — the direct INSERT grant is revoked and
-- messages_insert_assigned dropped (09.15/09.16 pin that half). This file
-- pins the RPC half:
--   1. POSITIVES — the assigned attorney / assigned client send on their
--      thread's matter and the row persists with the D-RT4 stored author
--      name (from profiles — the handle_new_user mirror of the client
--      session's display-name source).
--   2. AUDIT (§8, Q3) — every successful send writes a message:create/
--      allowed row with the actor, the message resource id, and a
--      REDACTED summary ('message sent' — never the body).
--   3. DENY ROWS — the in-function gate re-asserts the exact
--      messages_insert_assigned authorization (D-SM1: is_active_member AND
--      thread->matter three-way org equality AND assigned client/attorney):
--      org-role-alone / cross-org / suspended / owner / anon each denied.
--   4. BODY CHECK — an empty body is rejected (messages_body_check) even
--      through the RPC (the write-side mapping contract twin of 08.10).
--   5. §8 NEGATIVE — a denied send writes NO audit row: after all the deny
--      rows, exactly the two positive sends' audit rows exist.
--   6. W2 ATTACHMENT ARM — the optional p_attachment_file_id parameter: the
--      legacy two-argument call still works (default null, JSON-null
--      attachment), a same-matter file links and returns the nested object,
--      and a cross-matter/unknown file is a typed check_violation that
--      writes neither a message nor an audit row.
--
-- Run AFTER 00_fixtures.sql .. 09_realtime_push.sql, under psql
-- -v ON_ERROR_STOP=1, by scripts/verify_policy_tests.sh (which applies
-- rpc/send_message.sql — the function + EXECUTE grant + the D-SM3
-- revocation — to the rehearsal project first). Same impersonation pattern
-- as 08/09: set_config request.jwt.* for auth.uid(); the denied sends raise
-- the in-function 'permission denied', matched by message so the battery's
-- own FAIL raise always propagates.
-- ============================================================================

\set ON_ERROR_STOP on

-- ############################################################################
-- POSITIVES — assigned attorney / assigned client send on the thread's matter.
-- ############################################################################

-- CHECK 10.01 — POS: partner-a (org-a, partner/active, assigned attorney on
-- matter 1) sends on thread 1 (matter 1). The RPC returns the persisted row
-- as jsonb (audit follow-up 2026-09-27 — no client re-read), the row
-- persists, and the stored author is the D-RT4 name from
-- profiles ('Partner A' — never PII, the client-session source). The row is
-- deliberately NOT rolled back: its audit row is asserted by 10.03/10.10.
set role authenticated;
do $$
declare
  v_row    jsonb;
  v_author text;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select public.send_message('60000000-0000-4000-8000-000000000001', 'Demo audited-send message (attorney)') into v_row;
  if v_row is null or v_row ->> 'id' is null then
    raise exception 'POLICY-BATTERY FAIL 10.01: send_message returned no row';
  end if;
  if v_row ->> 'author_display_name' <> 'Partner A' then
    raise exception 'POLICY-BATTERY FAIL 10.01: returned author is %, want Partner A (D-RT4 profiles source)', v_row ->> 'author_display_name';
  end if;
  if v_row ->> 'body' <> 'Demo audited-send message (attorney)' then
    raise exception 'POLICY-BATTERY FAIL 10.01: returned body does not match the sent body';
  end if;
  select author_display_name into v_author
    from public.messages
   where id = (v_row ->> 'id')::uuid;
  if v_author <> 'Partner A' then
    raise exception 'POLICY-BATTERY FAIL 10.01: stored author is %, want Partner A (D-RT4 profiles source)', v_author;
  end if;
end $$;
reset role;

-- CHECK 10.02 — POS: client-a (org-a, client/active, assigned client on
-- matter 1) sends on the same thread — the client side of the audited gate.
set role authenticated;
do $$
declare
  v_row    jsonb;
  v_author text;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000003', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000003"}', false);
  select public.send_message('60000000-0000-4000-8000-000000000001', 'Demo audited-send message (client)') into v_row;
  if v_row is null or v_row ->> 'id' is null then
    raise exception 'POLICY-BATTERY FAIL 10.02: send_message returned no row';
  end if;
  if v_row ->> 'author_display_name' <> 'Client A' then
    raise exception 'POLICY-BATTERY FAIL 10.02: returned author is %, want Client A (D-RT4 profiles source)', v_row ->> 'author_display_name';
  end if;
  select author_display_name into v_author
    from public.messages
   where id = (v_row ->> 'id')::uuid;
  if v_author <> 'Client A' then
    raise exception 'POLICY-BATTERY FAIL 10.02: stored author is %, want Client A (D-RT4 profiles source)', v_author;
  end if;
end $$;
reset role;

-- CHECK 10.03 — POS (§8 audit shape, Q3): the two successful sends produced
-- message:create/allowed rows with the actor, the message resource id, and
-- the REDACTED summary 'message sent' — contract §8 coverage by
-- construction (the privileged observer reads audit_events; no client role
-- holds a direct grant, D-P0C4).
do $$
declare
  v_shape bigint;
begin
  select count(*) into v_shape
    from public.audit_events
   where action = 'message:create'
     and outcome = 'allowed'
     and resource_type = 'message'
     and resource_id is not null
     and redacted_summary = 'message sent';
  if v_shape <> 2 then
    raise exception 'POLICY-BATTERY FAIL 10.03: redacted message:create audit rows = %, want 2 (attorney + client sends)', v_shape;
  end if;
end $$;

-- ############################################################################
-- DENY ROWS — the in-function gate (D-SM1). Each denial raises the RPC's
-- 'permission denied' BEFORE anything is written; the battery matches by
-- message so its own FAIL raise always propagates.
-- ############################################################################

-- CHECK 10.04 — NEG (org role alone): partner-a is an ACTIVE org-a partner
-- but has NO assignment on matter 4 — sending on thread 4 is denied by the
-- in-function gate, proving "an org role alone never grants the write".
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    perform public.send_message('60000000-0000-4000-8000-000000000004', 'Org-role-alone send attempt');
    raise exception 'POLICY-BATTERY FAIL 10.04: org-role-alone send succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then
      raise;
    end if;
    null; -- expected: the in-function permission-denied raise
  end;
end $$;
reset role;

-- CHECK 10.05 — NEG (cross-org): partner-b is assigned as attorney on an
-- org-a matter (5) but is an ACTIVE member of org-b ONLY — the gate's
-- is_active_member tests the thread's org (org-a), so the assignment grants
-- nothing through the RPC either.
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000004', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000004"}', false);
  begin
    perform public.send_message('60000000-0000-4000-8000-000000000001', 'Cross-org send attempt');
    raise exception 'POLICY-BATTERY FAIL 10.05: cross-org send succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then
      raise;
    end if;
    null; -- expected: the in-function permission-denied raise
  end;
end $$;
reset role;

-- CHECK 10.06 — NEG (stale access): suspended-a IS assigned as attorney on
-- matter 6 but its org-a membership is 'suspended' — the gate's
-- is_active_member arm (status = 'active') denies the send.
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000005', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000005"}', false);
  begin
    perform public.send_message('60000000-0000-4000-8000-000000000006', 'Stale-access send attempt');
    raise exception 'POLICY-BATTERY FAIL 10.06: suspended send succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then
      raise;
    end if;
    null; -- expected: the in-function permission-denied raise
  end;
end $$;
reset role;

-- CHECK 10.07 — NEG (platform_owner_admin): the owner (0001) is never
-- assigned on any matter, so the gate denies its sends always. RESIDUAL
-- (design review Q5, recorded): if an owner account were ever assigned on a
-- matter, the gate WOULD grant — the categorical matrix deny is an
-- operational invariant, not a mechanism guarantee; fixtures never create
-- that state.
set role authenticated;
do $$
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000001', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000001"}', false);
  begin
    perform public.send_message('60000000-0000-4000-8000-000000000001', 'Owner send attempt');
    raise exception 'POLICY-BATTERY FAIL 10.07: platform_owner_admin send succeeded';
  exception when raise_exception then
    if sqlerrm like '%POLICY-BATTERY FAIL%' then
      raise;
    end if;
    null; -- expected: the in-function permission-denied raise
  end;
end $$;
reset role;

-- CHECK 10.08 — NEG (unauthenticated): anon holds NO EXECUTE grant on
-- send_message (the RPC file grants authenticated only), so the call is
-- denied at the privilege layer before the function body runs.
set role anon;
do $$
begin
  begin
    perform public.send_message('60000000-0000-4000-8000-000000000001', 'Anon send attempt');
    raise exception 'POLICY-BATTERY FAIL 10.08: anon send succeeded';
  exception when insufficient_privilege then
    null; -- expected: no EXECUTE grant
  end;
end $$;
set role authenticated;

-- CHECK 10.09 — NEG (body CHECK through the RPC): an empty body is rejected
-- by messages_body_check even on the audited path — the function passes
-- p_body through and the schema CHECK fires (the write-side mapping
-- contract; the privileged twin is 09.10). Nothing is written.
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    select public.send_message('60000000-0000-4000-8000-000000000001', '') into v_row;
    raise exception 'POLICY-BATTERY FAIL 10.09: empty-body send succeeded';
  exception when check_violation then
    null; -- expected: messages_body_check
  end;
end $$;
reset role;

-- CHECK 10.10 — NEG (§8 negative): after all the deny rows, exactly the two
-- positive sends' audit rows exist — a denied send writes NO audit row
-- (the gate raises before the insert and the write_audit call).
do $$
declare
  v_cnt bigint;
begin
  select count(*) into v_cnt
    from public.audit_events
   where action = 'message:create';
  if v_cnt <> 2 then
    raise exception 'POLICY-BATTERY FAIL 10.10: message:create audit rows = % after the deny rows, want exactly 2 (only successful sends are audited)', v_cnt;
  end if;
end $$;

-- CHECK 10.11 — NEG (Batch B whitespace validation): a whitespace-only body
-- passes the messages_body_check (body <> '') but is rejected by the RPC's
-- trim gate with the same check_violation SQLSTATE. Nothing is written.
set role authenticated;
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    select public.send_message('60000000-0000-4000-8000-000000000001', '   ') into v_row;
    raise exception 'POLICY-BATTERY FAIL 10.11: whitespace-only send succeeded';
  exception when check_violation then
    null; -- expected: Batch B trim gate (check_violation SQLSTATE)
  end;
end $$;
reset role;

-- CHECK 10.12 — NEG (Batch B length validation): a 2001-char body has no
-- schema CHECK to catch it, so the RPC's length gate rejects it with the
-- check_violation SQLSTATE. Nothing is written.
set role authenticated;
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    select public.send_message('60000000-0000-4000-8000-000000000001', repeat('x', 2001)) into v_row;
    raise exception 'POLICY-BATTERY FAIL 10.12: oversized send succeeded';
  exception when check_violation then
    null; -- expected: Batch B length gate (check_violation SQLSTATE)
  end;
end $$;
reset role;

-- CHECK 10.13 — NEG (§8 negative, Batch B): after the 10.11/10.12 denies,
-- still exactly two message:create audit rows — a validation-denied send
-- writes NO audit row (the gate raises before the insert).
do $$
declare
  v_cnt bigint;
begin
  select count(*) into v_cnt
    from public.audit_events
   where action = 'message:create';
  if v_cnt <> 2 then
    raise exception 'POLICY-BATTERY FAIL 10.13: message:create audit rows = % after the Batch B deny rows, want exactly 2 (only successful sends are audited)', v_cnt;
  end if;
end $$;

-- ############################################################################
-- W2 ATTACHMENTS — the optional p_attachment_file_id arm (migration 37).
-- The two-argument call shape must keep working (default null) and a linked
-- file must be gated on the thread's own org AND matter.
-- ############################################################################

-- CHECK 10.14 — POS (legacy call unchanged): the original two-argument send
-- still resolves through the default and returns the row with a JSON-null
-- `attachment` key and a null stored attachment_file_id. This row is
-- deliberately NOT rolled back: its audit row is asserted by 10.18.
set role authenticated;
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select public.send_message('60000000-0000-4000-8000-000000000001', 'Demo legacy-shape send') into v_row;
  if v_row is null or v_row ->> 'id' is null then
    raise exception 'POLICY-BATTERY FAIL 10.14: legacy two-argument send returned no row';
  end if;
  if v_row ->> 'attachment_file_id' is not null then
    raise exception 'POLICY-BATTERY FAIL 10.14: legacy send stored attachment_file_id = %', v_row ->> 'attachment_file_id';
  end if;
  if jsonb_typeof(v_row -> 'attachment') <> 'null' then
    raise exception 'POLICY-BATTERY FAIL 10.14: legacy send attachment = %, want JSON null', v_row -> 'attachment';
  end if;
end $$;
reset role;

-- CHECK 10.15 — POS (attachment arm): partner-a sends on thread 1 (matter 1)
-- with file-1 (seeded on matter 1). The RPC returns the nested attachment
-- object built from public.files, the stored row carries the column, and the
-- file is the EXACT matter file the gate allowed.
set role authenticated;
do $$
declare
  v_row  jsonb;
  v_file uuid;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  select public.send_message(
           '60000000-0000-4000-8000-000000000001',
           'Demo attachment send',
           '70000000-0000-4000-8000-000000000001'
         ) into v_row;
  if v_row is null or v_row ->> 'id' is null then
    raise exception 'POLICY-BATTERY FAIL 10.15: attachment send returned no row';
  end if;
  if v_row ->> 'attachment_file_id' <> '70000000-0000-4000-8000-000000000001' then
    raise exception 'POLICY-BATTERY FAIL 10.15: returned attachment_file_id = %', v_row ->> 'attachment_file_id';
  end if;
  if v_row #>> '{attachment,id}' <> '70000000-0000-4000-8000-000000000001' then
    raise exception 'POLICY-BATTERY FAIL 10.15: attachment.id = %', v_row #>> '{attachment,id}';
  end if;
  if v_row #>> '{attachment,name}' <> 'file-1.pdf' then
    raise exception 'POLICY-BATTERY FAIL 10.15: attachment.name = %', v_row #>> '{attachment,name}';
  end if;
  if v_row #>> '{attachment,mime_type}' <> 'application/pdf' then
    raise exception 'POLICY-BATTERY FAIL 10.15: attachment.mime_type = %', v_row #>> '{attachment,mime_type}';
  end if;
  if v_row #>> '{attachment,size_bytes}' <> '1024' then
    raise exception 'POLICY-BATTERY FAIL 10.15: attachment.size_bytes = %', v_row #>> '{attachment,size_bytes}';
  end if;
  select attachment_file_id into v_file
    from public.messages
   where id = (v_row ->> 'id')::uuid;
  if v_file <> '70000000-0000-4000-8000-000000000001' then
    raise exception 'POLICY-BATTERY FAIL 10.15: stored attachment_file_id = %', v_file;
  end if;
end $$;
reset role;

-- CHECK 10.16 — NEG (cross-matter file): thread 1 is matter 1, but file-2
-- belongs to matter 2 — the attachment gate denies with check_violation and
-- NOTHING is written (no message row, no audit row; 10.18 pins the count).
set role authenticated;
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    select public.send_message(
             '60000000-0000-4000-8000-000000000001',
             'Cross-matter attachment attempt',
             '70000000-0000-4000-8000-000000000002'
           ) into v_row;
    raise exception 'POLICY-BATTERY FAIL 10.16: cross-matter attachment send succeeded';
  exception when check_violation then
    null; -- expected: the W2 attachment gate
  end;
  if exists (
    select 1 from public.messages
     where body = 'Cross-matter attachment attempt'
  ) then
    raise exception 'POLICY-BATTERY FAIL 10.16: denied send wrote a message row';
  end if;
end $$;
reset role;

-- CHECK 10.17 — NEG (unknown file): a reserved-but-never-seeded file id is
-- denied with check_violation and writes nothing.
set role authenticated;
do $$
declare
  v_row jsonb;
begin
  perform set_config('request.jwt.claim.sub', '10000000-0000-4000-8000-000000000002', false);
  perform set_config('request.jwt.claims', '{"sub":"10000000-0000-4000-8000-000000000002"}', false);
  begin
    select public.send_message(
             '60000000-0000-4000-8000-000000000001',
             'Unknown attachment attempt',
             '70000000-0000-4000-8000-00000000ffff'
           ) into v_row;
    raise exception 'POLICY-BATTERY FAIL 10.17: unknown-file attachment send succeeded';
  exception when check_violation then
    null; -- expected: the W2 attachment gate
  end;
  if exists (
    select 1 from public.messages
     where body = 'Unknown attachment attempt'
  ) then
    raise exception 'POLICY-BATTERY FAIL 10.17: denied send wrote a message row';
  end if;
end $$;
reset role;

-- CHECK 10.18 — §8 negative (W2): after the attachment deny rows, exactly
-- FOUR message:create audit rows exist — the two original positives (10.01,
-- 10.02), the legacy-shape positive (10.14) and the attachment positive
-- (10.15). A denied attachment send writes NO audit row (the gate raises
-- before the insert and write_audit), and a linked file never appears in the
-- redacted summary.
do $$
declare
  v_cnt bigint;
begin
  select count(*) into v_cnt
    from public.audit_events
   where action = 'message:create';
  if v_cnt <> 4 then
    raise exception 'POLICY-BATTERY FAIL 10.18: message:create audit rows = % after the W2 rows, want exactly 4', v_cnt;
  end if;
  if exists (
    select 1 from public.audit_events
     where action = 'message:create'
       and redacted_summary <> 'message sent'
  ) then
    raise exception 'POLICY-BATTERY FAIL 10.18: an audit summary leaked beyond the redacted generic';
  end if;
end $$;