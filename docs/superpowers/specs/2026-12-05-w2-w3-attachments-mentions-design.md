# W2/W3 — Matter Discussion attachments and mentions (design)

Date: 2026-12-05
Status: approved by the owner in-session (four architecture forks, all
recommended options). W1 landed 2026-12-04 (`c530fec`, merge `4b5728c`,
close-out merge `16d7f13`).

## Context

W1 promoted the Matter Discussion surface onto the messaging seam
(`message_threads` / `messages`). The real rows deliberately carry no
preview, citation, flag or attachment because those columns do not exist.
W2 and W3 close the two remaining non-encryption gaps from the §8 plan:

- **W2** — attach one matter file to a discussion post, persisted and
  rendered.
- **W3** — highlight `@Name` mentions and offer a participant picker in the
  composer.

End-to-end encryption stays parked: it needs owner decisions on key
management, threat model and recovery, and a surface that stores plaintext
server-side must not claim E2E.

## W2 — attachments

### Chosen shape

- The composer's attach affordance opens a **picker over the matter's
  existing files** (`StorageGateway.fetchFiles(matterId)`), not a new
  upload path. Files are uploaded through the already-audited Files tab;
  the discussion only links to them. This keeps one upload path, one bucket
  policy and one audit trail.
- The link is **persisted** as `public.messages.attachment_file_id`
  (nullable, FK to `public.files(id)`, `on delete set null`) — one
  attachment per post, matching the design's single chip.
- `send_message` is extended with an optional `p_attachment_file_id uuid`
  and stays the **only** message write path. Inside the definer function the
  file must resolve with the same org and the same matter as the thread;
  otherwise the call raises a typed `check_violation`. The insert and the
  audit row stay in one transaction.
- Reads use the existing RLS-scoped `messages` SELECT plus a PostgREST
  embed of `files(id, name, mime_type, size_bytes)`. The file gate
  (`files_select_assigned`) and the message gate are the same assignment
  gate, so an embed can never widen visibility.
- The chip opens a short-lived signed URL (`StorageGateway.createDownloadUrl`,
  the existing 60-second TTL) through the registered `UriOpener` port.

### Rejected alternatives

- **New upload from the composer** — duplicates the Files-tab upload path,
  needs picker bytes in the discussion feature, and adds progress/error UI
  for no new capability.
- **`files.message_id`** — mutates a row that has no write grant (metadata
  writes are RPC-only) and makes a matter file belong to at most one
  message.
- **Session-only attachments** — not real across devices or reopens; the
  point of W1 was to stop shipping demo state.
- **A separate `message_attachments` join table** — a many-to-many slice
  the design does not need; one chip per post is the product shape.

### Contracts

Domain (`features/discussions/domain`):

```dart
class DiscussionAttachment {
  final String? fileId;      // null only for the 2026-12-03 synthetic seed
  final String fileName;
  final String? mimeType;
  final int? sizeBytes;
}

abstract interface class DiscussionGateway {
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(String threadId);
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  });
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  });
}
```

Messaging (`features/messaging/domain`), additive:

```dart
class MessageAttachment { fileId, fileName, mimeType, sizeBytes }
class Message { ..., MessageAttachment? attachment }
Future<Result<Message>> sendMessage(
  String threadId,
  String body, {
  String? authorDisplayName,
  String? attachmentFileId,
});
```

Data:

- `SupabaseMessageApiImpl.fetchMessages` selects
  `attachment_file_id, attachment:files(id, name, mime_type, size_bytes)`.
- `sendMessage` passes `p_attachment_file_id` only when non-null (existing
  calls keep the exact current params).
- `SupabaseMessageGateway` maps the embed to `MessageAttachment`.
- `send_message` returns the row plus a nested `attachment` object built
  from `files`, so the client maps the persisted row without a re-read.
- `SupabaseDiscussionGateway` takes `MessageGateway` + `StorageGateway`:
  resolves the thread's `matterId` through `fetchThreads`, lists files for
  the picker, maps an attachment to the post, and delegates the signed URL
  to `createDownloadUrl`. `FakeDiscussionGateway` serves a deterministic
  two-file matter corpus and maps a selected id into the appended post.

### UI

- Attach button (existing icon) → loading state → bottom sheet titled
  "Attach from matter files" listing name + size; empty/error states.
- Selecting a file shows a removable pending chip above the input row.
- Send passes the file id; success clears the pending chip, failure keeps
  it for retry (the W1 draft rule).
- Post chips render `fileName`; tapping mints and opens the signed URL.
  Seeded posts without a `fileId` keep the demo snackbar (honest: there is
  no object behind them).

### Migration and rollout

- `supabase/migrations/37_message_attachments.sql` (+ `.down.sql`):
  add the column, FK and index; no new grants or policies.
- `supabase/rpc/send_message.sql`: the optional parameter, the file gate,
  the nested return, and updated comments.
- `supabase/tests/10_send_message_rls.sql`: positive attachment send,
  cross-matter file denial, unknown-file denial, and the no-attachment
  legacy call unchanged.
- **Apply status:** the current owner token cannot upgrade the cloud project
  (`DbConfigLoginRoleStatusError`, 403). The migration ships in-repo and is
  applied by the owner later; the live battery remains owner-side. This is
  recorded in the wave close-out, not hidden.

## W3 — mentions

### Chosen shape

Client-only, no backend change:

- A pure parser (`findMentionSpans(body, participants)`) returns
  non-overlapping `@Name` ranges, longest name first, case-insensitive,
  bounded by non-word characters so `@Ann` never matches inside `@Anna`.
- The post body renders as `RichText`; spans are primary-coloured and
  semi-bold.
- The tag button (existing `sell_outlined` icon) opens a participant sheet
  seeded from the loaded thread's `participants`; tapping inserts
  `@Name ` at the cursor in the composer.
- No notification producer, no identity claim, no mention persistence:
  highlights are derived from the body and the roster, so they survive
  reloads without a schema.

### Rejected alternatives

- **Mention notifications** — needs identity, preferences and a producer;
  not expressible with the current `participants text[]` / display-name
  model.
- **Storing mention ids** — duplicates what the body already says and
  creates stale references when a participant list changes.

## Tests and gates

- W2: message API (param only when present, embed mapping), message gateway,
  discussion adapter (list/send/url/failures), cubit (picker/send/clear),
  screen (sheet, pending chip, send carries id, chip opens), fake parity.
- W3: parser unit table (word boundaries, longest-first, case, punctuation),
  rich-text widget test, composer insert test, participant sheet test.
- SQL: the `10_send_message_rls.sql` additions; static
  `verify_policy_tests.sh --check` in CI; live battery owner-side.
- Repo gates each wave: `flutter analyze`, `dart format`, `verify_ledger.sh`,
  `verify_arb_parity.sh`, `verify_policy_tests.sh --check`, full
  `flutter test`; suite pins updated in `README.md` and `docs/DEEP_DIVE.md`.
- Device: W2/W3 pass on the attached Infinix X6882; the W1 IME re-check
  runs first.

## Out of scope

- E2E encryption (parked, owner decisions required).
- Multiple attachments per post, attachment upload from the composer,
  attachment deletion.
- Push notifications for mentions.
