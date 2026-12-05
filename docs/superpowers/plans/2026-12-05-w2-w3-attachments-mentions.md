# W2/W3 implementation plan — attachments and mentions

Date: 2026-12-05
Spec: `docs/superpowers/specs/2026-12-05-w2-w3-attachments-mentions-design.md`
Execution: two branches/PRs (W2, then W3), local gates before each PR, CI
authoritative, merge with `gh pr merge --merge --delete-branch`. No push to
`main` directly. The owner's `analysis_options.yaml` is never touched.

## Global constraints

- Never touch `test/screenshots`, `test/responsive/screenshot_capture_test.dart`,
  `test/support/render_fonts.dart`, `docs/adr/`; never run `--update-goldens`.
- Dated docs are point-in-time: append, never rewrite.
- l10n additive in en/ar/tr with English `@` metadata; `dart format` before
  each commit.
- Migration is additive and applied later (owner token 403 on the cloud
  project); the repo is the source of truth.
- The discussion fake must exercise the same cubit write path (no UI-only
  branch).

## W2 — attachments

### Task 1 — SQL slice

Files: `supabase/migrations/37_message_attachments.sql` (+ `.down.sql`),
`supabase/rpc/send_message.sql`, `supabase/tests/10_send_message_rls.sql`,
`scripts/verify_policy_tests.sh` (apply 37 in the rehearsal order).

Steps:
1. Add `attachment_file_id uuid references public.files(id) on delete set
   null` + index; down drops the index and column.
2. Extend `send_message(p_thread_id uuid, p_body text, p_attachment_file_id
   uuid default null)`; gate the file on the thread's matter + org; return
   the row with `attachment` built from `files`; keep the audit unchanged.
3. Battery: positive attachment send (row + nested attachment), wrong-matter
   file denied, unknown id denied, legacy call still green.
4. Static check: `bash scripts/verify_policy_tests.sh --check`.
   Live battery is owner-side (no DB access here).

### Task 2 — messaging contracts and data

Files: `lib/features/messaging/domain/message.dart` (new `MessageAttachment`),
`message_gateway.dart`, `lib/data/messaging/supabase_message_api.dart`,
`supabase_message_api_impl.dart`, `supabase_message_gateway*.dart`, tests
under `test/data/messaging/` and `test/features/messaging/`.

Steps:
1. Add `MessageAttachment` (fileId, fileName, mimeType, sizeBytes) and
   `Message.attachment` (optional); update props.
2. `MessageGateway.sendMessage` optional `attachmentFileId`.
3. API: select embed `attachment:files(...)`; pass `p_attachment_file_id`
   only when non-null; map the embed and the RPC nested object.
4. Update fake API/gateway test doubles for the new optional parameter.
5. Run the messaging tests.

### Task 3 — discussion domain, fake, adapter, DI

Files: `lib/features/discussions/domain/discussion.dart`,
`discussion_gateway.dart`, `lib/features/discussions/data/fake_discussion_gateway.dart`,
`lib/data/discussions/supabase_discussion_gateway.dart`,
`lib/app/service_locator_features.dart`, tests.

Steps:
1. `DiscussionAttachment` gains `fileId/mimeType/sizeBytes` (nullable);
   seeded demo chip keeps a null id.
2. Gateway: `fetchAttachments`, `sendPost(..., attachmentFileId)`,
   `attachmentDownloadUrl`.
3. Fake: deterministic matter-file corpus; send maps the chosen id; fake URL.
4. Adapter: resolve `matterId` via `fetchThreads`, list `StorageGateway`
   files, map the embed, delegate URL to `createDownloadUrl`; constructor
   takes `StorageGateway`.
5. Register the adapter with both seams; service-locator tests unchanged
   plus the new dependency.
6. Adapter/fake unit tests.

### Task 4 — cubit and UI

Files: `discussion_thread_state.dart`, `discussion_thread_cubit.dart`,
`discussion_thread_screen.dart`, `lib/l10n/app_{en,ar,tr}.arb`, tests.

Steps:
1. State: `attachmentsLoading`, `attachmentsError`, `pendingAttachment`.
2. Cubit: `loadAttachments(threadId)` (returns the list for the sheet),
   `selectAttachment`, `clearAttachment`, `send` passes the id and clears
   on success; `attachmentUrl(threadId, fileId)`.
3. Composer: attach button wired, sheet (name + size, empty/error), pending
   chip with remove; send unchanged otherwise.
4. Post chip: open the signed URL through `UriOpener`; failure snackbar;
   null id keeps the demo snackbar.
5. l10n keys: sheet title, empty copy, remove tooltip, open failure.
6. Widget tests for the sheet, pending chip, send id and open path.

### Task 5 — W2 gates and landing

1. `dart format --set-exit-if-changed lib test`, `flutter analyze`,
   `flutter test` (suite + declarations), ledger/ARB/policy checks.
2. Update `README.md:36` and `docs/DEEP_DIVE.md` pins to the measured
   counts.
3. Commit, push branch, PR, CI green, merge.

## W3 — mentions

### Task 6 — parser

Files: `lib/features/discussions/domain/mention_parser.dart`, unit test.

Steps: `MentionSpan(start, end, name)`; `findMentionSpans(body, participants)`
longest-first, case-insensitive, word-boundary guarded, non-overlapping;
table test (prefixes, punctuation, Arabic names, duplicates).

### Task 7 — render and composer

Files: `discussion_thread_screen.dart`, `discussion_thread_state.dart` (or a
derived participants getter), l10n, tests.

Steps: body `RichText` with primary + w600 mention spans; tag button opens
the participant sheet; tapping inserts `@Name ` at the cursor; empty sheet
copy; widget tests (highlight and insert).

### Task 8 — W3 gates and landing

Same as Task 5, plus the device pass covering W1 IME, W2 attachment flow and
W3 mentions. Close-out docs after merge (separate docs PR) and pins updated
if tests changed.

## Review focus

- The RPC stays the only message write path and the file gate is the same
  matter+assignment gate (no widening).
- The embed cannot expose a file the caller cannot read.
- Existing `send_message` callers send the exact same params (no
  `p_attachment_file_id` key when null).
- A failed send keeps the attachment and the draft; a failed URL open does
  not crash the screen.
- Mention parser never highlights inside a longer name or mid-word.
- No new keys break ARB parity; no frozen test edited without an explicit
  owner decision.
