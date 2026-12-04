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
/// insert-only write path (server gate `messages_insert_assigned`; no
/// edit/delete/attachments in this slice) and [watchPosts] is the live
/// INSERT channel. Attachments, citations and review flags have no column on
/// the messaging schema — mapped rows carry empty/null/false for those
/// design fields rather than fabricated values.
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

  /// Sends one post on the thread (insert-only). The returned post is the
  /// persisted row; consumers dedupe by id because the live channel may
  /// deliver it too. [authorDisplayName] is the session's stored display
  /// name — never an identity claim (the messaging D-RT4 convention).
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
  });

  /// Live INSERT delivery for one discussion. The fake is a deterministic
  /// never-emitting stream; the caller must cancel the subscription (the
  /// cubit's close does).
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId);
}
