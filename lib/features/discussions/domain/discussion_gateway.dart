import 'dart:async';

import 'package:legalhub/core/errors/result.dart';

import 'discussion.dart';
import 'discussion_realtime_event.dart';

/// Integration boundary for the Matter Discussion surface.
///
/// The surface shipped demo-only (Phase 10 §2.2 promotion, 2026-12-03); the
/// W1 slice (2026-12-04) promoted the transcript onto the **shipped
/// messaging seam** without widening the frozen `Message`/`MessageThread`
/// contracts: [SupabaseDiscussionGateway] maps the applied `message_threads`
/// / `messages` tables onto [DiscussionThread]/[DiscussionPost], and the
/// write/live paths delegate to `MessageGateway.sendMessage` /
/// `watchMessages`. Env-less runs and all tests keep the credential-free
/// [FakeDiscussionGateway] with the design's synthetic corpus.
///
/// [fetchThread] stays the read surface for one transcript; [sendPost] is the
/// write path and [watchPosts] is the live INSERT channel. W2 (2026-12-05)
/// adds the attachment arm: [fetchAttachments] lists the thread matter's
/// existing files (the same audited Files-tab upload path — the discussion
/// never uploads), [sendPost] links one file id through the extended
/// `send_message` RPC, and [attachmentDownloadUrl] mints the short-lived
/// signed URL for a chip. Citations and review flags still have no column on
/// the messaging schema — mapped rows carry empty/null/false for those design
/// fields rather than fabricated values.
///
/// Return convention matches the project's [Result] boundary (§D.4) —
/// failures arrive as `Failure` with `AppError`, never raw exceptions.
abstract interface class DiscussionGateway {
  /// The caller's assignment-scoped discussion list (the messaging
  /// `message_threads_select_assigned` gate server-side). The fake serves
  /// the design's three synthetic threads.
  Future<Result<List<DiscussionThread>>> fetchThreads();

  /// One thread's transcript, or a `discussion_not_found` failure for an
  /// unknown id (a deep link may carry a stale id).
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId);

  /// The thread matter's existing files, as the composer's attachment
  /// picker lists them (W2). Server-side this is `files_select_assigned`
  /// scoped to the thread's own matter; the fake serves a deterministic
  /// two-file corpus. Empty means the matter has no files yet — an error
  /// means the list could not be read (the sheet shows a retry).
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(String threadId);

  /// Sends one post on the thread. The returned post is the persisted row;
  /// consumers dedupe by id because the live channel may deliver it too.
  /// [authorDisplayName] is the session's stored display name — never an
  /// identity claim (the messaging D-RT4 convention). W2's
  /// [attachmentFileId] links one existing matter file through the audited
  /// send RPC; the server gate rejects a file from another matter.
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  });

  /// A short-lived signed URL for one linked matter file (W2). The storage
  /// gateway owns the 60-second TTL and the bucket policy; a file the caller
  /// cannot read fails as `attachment_not_found` rather than a raw provider
  /// error.
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  });

  /// Live INSERT delivery for one discussion. The fake is a deterministic
  /// never-emitting stream; the caller must cancel the subscription (the
  /// cubit's close does).
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId);
}
