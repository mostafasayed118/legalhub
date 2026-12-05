-- rpc/send_message.sql — audited message send (DESIGN REVIEWED 2026-08-08,
-- W2 attachment arm added 2026-12-05 — rehearsal-ready, NOT applied).
-- Source of truth: docs/send_message_gate_review_2026-08-08.md (Q1–Q6) +
-- docs/send_message_rpc_plan_2026-08-08.md (D-SM1..D-SM3) +
-- docs/superpowers/specs/2026-12-05-w2-w3-attachments-mentions-design.md.
-- Backout: rpc/_down.sql (drop function; the blanket revoke covers the grant).
--
-- The realtime-push review-Q6 follow-up: the app's message write path was a
-- policy-gated direct INSERT with NO contract §8 audit (the same posture as
-- the demo seeds). This RPC makes every send audited by construction:
--   D-SM1 — security definer + an explicit in-function gate (RLS does NOT
--           apply inside a definer function, so the gate IS the sole write
--           authorization): is_active_member(org) AND the thread->matter
--           three-way org equality AND assigned client/attorney — the exact
--           messages_insert_assigned authorization re-asserted.
--   Q4   — the org resolution the client previously performed as a pre-read
--           moves into the function (an unreadable thread = typed denial).
--   D-SM3 — when this ships with the T5 apply, the direct-INSERT grant is
--           revoked and messages_insert_assigned is dropped, so this RPC
--           becomes the ONLY write path.
--
-- W2 (attachment arm, 3-arg signature): a post may link ONE existing matter
-- file through `p_attachment_file_id` (migration 37 adds the column). The
-- parameter is optional; the two-argument call shape and every existing
-- caller are unchanged (Postgres resolves the default). The link is gated on
-- the THREAD's own org AND matter (the same matter the message gate just
-- resolved), so a sender can never attach a file they cannot read through
-- files_select_assigned, and can never cross matters. A failed attachment
-- gate raises check_violation BEFORE any insert or audit row.
--
-- Author display name (D-RT4 stored-name convention): read from profiles
-- (the handle_new_user mirror of raw_user_meta_data ->> 'display_name' —
-- the same source the client session's displayName comes from), with the
-- generic fallback the client impl uses ('Demo client'); never PII.
--
-- Full-row return (audit follow-up 2026-09-27): the function returns the
-- persisted row as jsonb (id, thread_id, author_display_name, body,
-- sent_at) so the client maps the VO from the RPC response directly — the
-- previous id-only return forced a follow-up fetchMessages re-read per
-- send. W2 appends an `attachment` object (id, name, mime_type,
-- size_bytes) built from public.files, or JSON null when no file is
-- linked. The gate, the audit, and the grants are untouched.

-- The W2 signature supersedes the two-argument function. Dropping the old
-- overload FIRST keeps exactly one send path (two overloads would also make
-- the named-parameter PostgREST call ambiguous) and is safe for every
-- existing two-argument caller via the default. The old grant drops with it.
drop function if exists public.send_message(uuid, text);

create or replace function public.send_message(
  p_thread_id          uuid,
  p_body               text,
  p_attachment_file_id uuid default null
) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  v_org        uuid;
  v_matter     uuid;
  v_author     text;
  v_attachment jsonb;
  v_row        jsonb;
begin
  -- D-SM1 gate: the exact messages_insert_assigned authorization, asserted
  -- inside the function. The thread must resolve through its matter with
  -- the three-way org equality AND the caller must be an active member of
  -- the thread's org AND assigned (client or attorney) on the matter. The
  -- matter id is kept for the W2 attachment gate below.
  select t.organization_id, t.matter_id into v_org, v_matter
    from public.message_threads t
    join public.matters m on m.id = t.matter_id
      and m.organization_id = t.organization_id
   where t.id = p_thread_id
     and public.is_active_member(t.organization_id)
     and (m.assigned_client_id = auth.uid()
          or m.assigned_attorney_id = auth.uid());
  if v_org is null then
    raise exception 'permission denied';
  end if;

  -- Batch B validation (mirror create_matter trim pattern): reject
  -- whitespace-only and oversized bodies server-side. Raised with the
  -- check_violation errcode so the SQLSTATE matches the messages_body_check
  -- mapping contract — battery 10.09 (empty body -> check_violation) keeps
  -- passing, and the new whitespace/oversize denies surface identically.
  -- The composer trims client-side; this is the authoritative gate for any
  -- other caller.
  if p_body is null or trim(p_body) = '' then
    raise exception 'message body is required' using errcode = 'check_violation';
  end if;
  if char_length(p_body) > 2000 then
    raise exception 'message body too long' using errcode = 'check_violation';
  end if;

  -- W2 attachment gate: the file must belong to the SAME org and the SAME
  -- matter as the thread (the gate above already proved the caller is
  -- assigned on that matter, and files_select_assigned uses the same
  -- assignment). A cross-matter/unknown file is a typed denial, never a
  -- silent null: the composer showed that file, so silently dropping it
  -- would be a lie. Runs BEFORE the insert and the audit.
  if p_attachment_file_id is not null then
    select jsonb_build_object(
             'id',         f.id,
             'name',       f.name,
             'mime_type',  f.mime_type,
             'size_bytes', f.size_bytes
           )
      into v_attachment
      from public.files f
     where f.id = p_attachment_file_id
       and f.organization_id = v_org
       and f.matter_id = v_matter;
    if v_attachment is null then
      raise exception 'attachment must be a matter file of this thread'
        using errcode = 'check_violation';
    end if;
  end if;

  select display_name into v_author
    from public.profiles
   where user_id = auth.uid();
  v_author := coalesce(nullif(v_author, ''), 'Demo client');

  insert into public.messages
    (organization_id, thread_id, author_display_name, body, attachment_file_id)
  values
    (v_org, p_thread_id, v_author, trim(p_body), p_attachment_file_id)
  returning to_jsonb(messages.*) into v_row;

  -- The client maps the returned row without a re-read; the nested object
  -- mirrors the read-path embed (attachment:files(...)). JSON null when no
  -- file is linked, so the key always exists.
  v_row := v_row || jsonb_build_object('attachment', v_attachment);

  -- Q3 — contract §8 audit: every successful send is audited. The summary
  -- is generic (redacted-only — never the body or the file name). Same
  -- implicit transaction as the insert: a write_audit failure rolls the
  -- send back.
  perform public.write_audit(
    'message:create', 'allowed',
    p_organization_id  => v_org,
    p_resource_type    => 'message',
    p_resource_id      => (v_row ->> 'id')::uuid,
    p_redacted_summary => 'message sent'
  );

  return v_row;
end;
$$;

revoke execute on function public.send_message(uuid, text, uuid) from public, anon;
grant execute on function public.send_message(uuid, text, uuid) to authenticated;

-- D-SM3 (gate review Q6): the direct-INSERT surface is revoked so this RPC
-- becomes the ONLY message write path — every write is §8-audited by
-- construction, and no un-audited INSERT path can reappear without an
-- explicit grant re-add. The SELECT policy (messages_select_assigned, the
-- delivery gate) is untouched; the policy count moves 11 -> 10 and the
-- battery pins both halves of the revocation (09.15 privilege-layer deny,
-- 09.16 policy gone). Backout: git-revert of this block (the policy + grant
-- re-add), per the gate review §6 — the _down.sql drop above is the
-- function half of the pairing.
revoke insert on public.messages from authenticated;
drop policy if exists messages_insert_assigned on public.messages;
