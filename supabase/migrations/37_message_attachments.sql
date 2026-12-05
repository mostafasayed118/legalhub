-- 37_message_attachments.sql — one matter file linked per message (W2, W1 2026-12-04/05)
-- Source of truth: docs/superpowers/specs/2026-12-05-w2-w3-attachments-mentions-design.md
-- Backout: 37_message_attachments.down.sql (same directory).
--
-- The Matter Discussion W2 slice: a discussion post may link ONE existing
-- matter file. The file itself is uploaded and registered through the already
-- audited Files path (storage.objects policy + register_matter_file RPC);
-- this migration only adds the link column. No new table, grant or policy:
--   * writes go through send_message (SECURITY DEFINER) exclusively — the
--     column is part of the insert the function already performs;
--   * reads ride the existing messages_select_assigned policy; the embedded
--     files row rides files_select_assigned. Both are the same matter
--     assignment gate, so the embed cannot widen visibility.
--
-- The FK is `on delete set null`: deleting a matter file (delete_matter_file)
-- clears the chip reference instead of blocking the delete. The function's
-- gate (same org AND same matter as the thread) is what keeps a message from
-- linking a file the sender cannot read; the FK only guarantees existence.
--
-- Apply order: this migration MUST be applied before rpc/send_message.sql
-- (the function references the column). File only for now — the owner's
-- current access token cannot upgrade the cloud project
-- (DbConfigLoginRoleStatusError 403), so the dev apply is owner-gated.

begin;

-- 37.1 the link column (nullable; null = the pre-W2 plain-text message)
alter table public.messages
  add column attachment_file_id uuid
  references public.files (id) on delete set null;

-- 37.2 reverse lookup: "which posts link this file?" (the delete path and
-- the embed both resolve by this column).
create index messages_attachment_file
  on public.messages (attachment_file_id);

commit;
