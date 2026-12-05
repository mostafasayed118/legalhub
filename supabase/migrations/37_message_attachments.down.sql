-- Backout for 37_message_attachments.sql (file only).
begin;

drop index if exists public.messages_attachment_file;
alter table public.messages drop column if exists attachment_file_id;

commit;
