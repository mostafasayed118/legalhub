import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/observability/error_reporter.dart';
import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';
import '../domain/discussion_gateway.dart';
import '../domain/discussion_realtime_event.dart';
import 'discussion_thread_state.dart';

/// Owns one discussion transcript.
///
/// [load] fetches the tapped thread's posts on screen open. [subscribe] opens
/// the live INSERT channel: delivered rows append (deduped by id, newest
/// [maxRetainedPosts] retained) and a reconnect signal re-backfills via the
/// shipped [DiscussionGateway.fetchThread] read. [send] is the write path —
/// on success the persisted row appends (the live channel may also deliver
/// it; dedupe handles the double-add), on failure the composer shows the
/// error inline and keeps the draft. W2 adds the attachment arm:
/// [loadAttachments] fills the picker with the thread matter's files,
/// [selectAttachment]/[clearAttachment] manage the one pending chip, [send]
/// links it through the audited RPC, and [attachmentUrl] mints a chip's
/// short-lived signed URL. Widgets render [DiscussionThreadState] and
/// dispatch intents; they never call the gateway directly.
class DiscussionThreadCubit extends Cubit<DiscussionThreadState> {
  DiscussionThreadCubit(this._gateway, {ErrorReporter? reporter})
    : _reporter = reporter,
      super(const DiscussionThreadState());

  final DiscussionGateway _gateway;
  final ErrorReporter? _reporter;

  /// The server-mirrored body cap (`send_message` validation). The
  /// discussion projection writes through the same RPC, so the client guard
  /// is the identical number — not a second limit.
  static const int maxPostLength = 2000;

  /// The retained transcript window: the bounded initial read is capped at
  /// the newest 200 rows server-side, and every append — live insert, merged
  /// pending row, sent row — keeps the newest [maxRetainedPosts] so the held
  /// transcript can never grow without bound.
  static const int maxRetainedPosts = 200;

  /// In-flight guard — the same contract as the thread-list cubit's `load`:
  /// the initial state IS loading, so the flag distinguishes "loading in
  /// flight" from "not loaded yet"; duplicate calls while in flight are
  /// ignored.
  bool _loading = false;

  StreamSubscription<DiscussionRealtimeEvent>? _live;
  String? _threadId;

  /// Rows delivered/sent while the transcript is not loaded (error/loading):
  /// buffered and merged into the next successful load instead of dropped.
  /// Bounded — a backfill re-reads the thread anyway, so the buffer is a
  /// loss-window shrinker, never a store.
  final List<DiscussionPost> _pendingLive = <DiscussionPost>[];
  static const int _maxPendingLive = 100;

  /// Loads one thread's transcript. The initial state is already loading, so
  /// the first open never re-emits a redundant loading frame; a retry after
  /// an error re-enters loading. Also the reconnect **backfill** path: the
  /// shipped read IS the backfill, so a recovered channel re-reads the thread
  /// and any row missed during the outage lands in the list.
  Future<void> load(String threadId) async {
    if (isClosed || _loading) {
      return;
    }
    _loading = true;
    if (state.view is! ViewLoading<DiscussionThreadDetail>) {
      emit(state.copyWith(view: const ViewLoading<DiscussionThreadDetail>()));
    }
    final Result<DiscussionThreadDetail> result;
    try {
      result = await _gateway.fetchThread(threadId);
    } finally {
      // Reset on throw too: a blown read must not wedge the retry guard.
      _loading = false;
    }
    if (isClosed) {
      return;
    }
    switch (result) {
      case Success<DiscussionThreadDetail>(value: final detail):
        emit(
          state.copyWith(
            view: ViewSuccess<DiscussionThreadDetail>(
              DiscussionThreadDetail(
                thread: detail.thread,
                posts: _mergePending(detail.posts),
              ),
            ),
          ),
        );
      case Failure<DiscussionThreadDetail>(error: final AppError error):
        emit(
          state.copyWith(
            view: viewStateForFailure<DiscussionThreadDetail>(error),
          ),
        );
    }
  }

  /// Subscribes to live INSERT delivery for the open discussion. Calling
  /// again for the same thread is a no-op; switching threads (or closing)
  /// cancels the previous subscription first.
  Future<void> subscribe(String threadId) async {
    if (isClosed) {
      return;
    }
    if (_live != null && _threadId == threadId) {
      return;
    }
    await unsubscribe();
    _threadId = threadId;
    // A new subscription is a new thread context — stale buffered rows
    // belong to the previous thread.
    _pendingLive.clear();
    _live = _gateway.watchPosts(threadId).listen(_onLiveEvent);
  }

  /// Cancels the live subscription. Safe to call when none is open.
  Future<void> unsubscribe() async {
    await _live?.cancel();
    _live = null;
  }

  void _onLiveEvent(DiscussionRealtimeEvent event) {
    switch (event) {
      case DiscussionLiveInsert(post: final DiscussionPost post):
        _appendLive(post);
      case DiscussionLiveReconnected():
        final String? threadId = _threadId;
        if (threadId != null) {
          // The channel recovered — re-backfill via the shipped read.
          unawaited(load(threadId));
        }
    }
  }

  /// Appends a delivered/sent row to the loaded transcript, deduped by id
  /// (the writer's own send arrives on the live channel too — the double-add
  /// is the expected case). A row before the transcript is loaded is
  /// buffered (bounded, deduped) and merged into the next successful load.
  void _appendLive(DiscussionPost post) {
    if (isClosed) {
      return;
    }
    final ViewState<DiscussionThreadDetail> current = state.view;
    if (current is! ViewSuccess<DiscussionThreadDetail>) {
      _bufferLive(post);
      return;
    }
    final List<DiscussionPost> posts = current.data.posts;
    if (posts.any((DiscussionPost p) => p.id == post.id)) {
      return;
    }
    emit(
      state.copyWith(
        view: ViewSuccess<DiscussionThreadDetail>(
          DiscussionThreadDetail(
            thread: current.data.thread,
            posts: _retained(<DiscussionPost>[...posts, post]),
          ),
        ),
      ),
    );
  }

  /// Trims a chronological list to its newest [maxRetainedPosts] rows.
  List<DiscussionPost> _retained(List<DiscussionPost> posts) {
    if (posts.length <= maxRetainedPosts) {
      return posts;
    }
    return posts.sublist(posts.length - maxRetainedPosts);
  }

  /// Buffers one undelivered row for the next successful load (dedupe by id,
  /// oldest-evicted past the cap).
  void _bufferLive(DiscussionPost post) {
    if (_pendingLive.any((DiscussionPost p) => p.id == post.id)) {
      return;
    }
    if (_pendingLive.length >= _maxPendingLive) {
      _pendingLive.removeAt(0);
    }
    _pendingLive.add(post);
  }

  /// Merges buffered rows into a freshly fetched transcript (dedupe by id —
  /// the backfill may already contain them), then drains the buffer. The
  /// result keeps the newest [maxRetainedPosts] rows.
  List<DiscussionPost> _mergePending(List<DiscussionPost> fetched) {
    if (_pendingLive.isEmpty) {
      return fetched;
    }
    final Set<String> ids = fetched.map((DiscussionPost p) => p.id).toSet();
    final List<DiscussionPost> merged = <DiscussionPost>[...fetched];
    for (final DiscussionPost pending in _pendingLive) {
      if (ids.add(pending.id)) {
        merged.add(pending);
      }
    }
    _pendingLive.clear();
    return _retained(merged);
  }

  /// Loads the thread matter's existing files for the attachment picker
  /// (W2). The sheet is rebuilt from [DiscussionThreadState] — loading,
  /// error (with retry), empty, or the list. A duplicate call while a load is
  /// in flight is ignored, and a thrown gateway lands on the error arm so the
  /// sheet can never stay stuck on the spinner.
  Future<void> loadAttachments(String threadId) async {
    if (isClosed || state.attachmentsLoading) {
      return;
    }
    emit(state.copyWith(attachmentsLoading: true, attachmentsError: null));
    final Result<List<DiscussionAttachment>> result;
    try {
      result = await _gateway.fetchAttachments(threadId);
    } catch (caughtError, caughtStackTrace) {
      reportCaughtError(
        _reporter,
        caughtError,
        caughtStackTrace,
        code: 'attachment_load_failed',
        userMessage: 'Unable to load the matter files. Please try again.',
        contextTag: 'LH-AUD-011 discussions.loadAttachments',
      );
      if (!isClosed) {
        emit(
          state.copyWith(
            attachmentsLoading: false,
            attachmentsError: const AppError(
              code: 'attachment_load_failed',
              userMessage: 'Unable to load the matter files. Please try again.',
            ),
          ),
        );
      }
      return;
    }
    if (isClosed) {
      return;
    }
    switch (result) {
      case Success<List<DiscussionAttachment>>(value: final files):
        emit(
          state.copyWith(
            attachmentsLoading: false,
            attachmentsError: null,
            attachments: files,
          ),
        );
      case Failure<List<DiscussionAttachment>>(error: final AppError error):
        emit(
          state.copyWith(attachmentsLoading: false, attachmentsError: error),
        );
    }
  }

  /// Marks [attachment] as the file the next send links. Selecting another
  /// file replaces it (the composer shows one chip, matching the schema's
  /// one-link column).
  void selectAttachment(DiscussionAttachment attachment) {
    if (isClosed) {
      return;
    }
    emit(state.copyWith(pendingAttachment: attachment));
  }

  /// Removes the pending chip without sending.
  void clearAttachment() {
    if (isClosed) {
      return;
    }
    emit(state.copyWith(pendingAttachment: null));
  }

  /// A short-lived signed URL for one linked file (W2). The screen opens it
  /// through the [UriOpener] port; failures surface the open-error snackbar.
  Future<Result<Uri>> attachmentUrl(String threadId, String fileId) {
    return _gateway.attachmentDownloadUrl(threadId: threadId, fileId: fileId);
  }

  /// Sends one post on the discussion. While in flight the composer
  /// disables; a failure surfaces [DiscussionThreadState.sendError] inline
  /// and the composer keeps the draft for a retry. W2's pending attachment
  /// rides the same call and is cleared only with the accepted send.
  Future<void> send(
    String threadId,
    String body, {
    String? authorDisplayName,
  }) async {
    if (state.sending || isClosed) {
      return;
    }
    // Client guard (mirrors the send_message RPC validation):
    // whitespace-only never hits the gateway (the composer already disables
    // it); oversized surfaces sendError without a round-trip.
    final String trimmed = body.trim();
    if (trimmed.isEmpty) {
      return;
    }
    if (trimmed.length > maxPostLength) {
      emit(
        state.copyWith(
          sendError: const AppError(
            code: 'message_too_long',
            userMessage: 'Message is too long (max $maxPostLength characters).',
          ),
        ),
      );
      return;
    }
    emit(state.copyWith(sending: true, sendError: null));
    // W2: the pending chip rides this attempt; it is cleared only with the
    // accepted send (a failure keeps it for retry, like the body).
    final DiscussionAttachment? attachment = state.pendingAttachment;
    final Result<DiscussionPost> result;
    try {
      result = await _gateway.sendPost(
        threadId,
        trimmed,
        authorDisplayName: authorDisplayName,
        attachmentFileId: attachment?.fileId,
      );
    } catch (caughtError, caughtStackTrace) {
      reportCaughtError(
        _reporter,
        caughtError,
        caughtStackTrace,
        code: 'message_send_failed',
        userMessage: 'Unable to send the message. Please try again.',
        contextTag: 'LH-AUD-011 discussions.sendPost',
      );
      // `sending` is itself the composer's in-flight guard; a thrown gateway
      // must land on the existing failure arm or the send button stays dead.
      if (!isClosed) {
        emit(
          state.copyWith(
            sending: false,
            sendError: const AppError(
              code: 'message_send_failed',
              userMessage: 'Unable to send the message. Please try again.',
            ),
          ),
        );
      }
      return;
    }
    if (isClosed) {
      return;
    }
    switch (result) {
      case Success<DiscussionPost>(value: final DiscussionPost post):
        // One emit: clear the in-flight flag and append the persisted row
        // (deduped by id — the live channel may deliver the same row again).
        emit(_appendedSendState(post));
      case Failure<DiscussionPost>(error: final AppError error):
        emit(state.copyWith(sending: false, sendError: error));
    }
  }

  /// The post-send state: the persisted row appended to a loaded transcript
  /// (when not already present), with the in-flight flag, the pending
  /// attachment and the send error cleared. When the transcript is not loaded
  /// the row joins the pending buffer instead of vanishing. The append keeps
  /// the newest [maxRetainedPosts] rows.
  DiscussionThreadState _appendedSendState(DiscussionPost post) {
    final ViewState<DiscussionThreadDetail> current = state.view;
    if (current is ViewSuccess<DiscussionThreadDetail> &&
        !current.data.posts.any((DiscussionPost p) => p.id == post.id)) {
      return state.copyWith(
        view: ViewSuccess<DiscussionThreadDetail>(
          DiscussionThreadDetail(
            thread: current.data.thread,
            posts: _retained(<DiscussionPost>[...current.data.posts, post]),
          ),
        ),
        sending: false,
        sendError: null,
        pendingAttachment: null,
      );
    }
    if (current is! ViewSuccess<DiscussionThreadDetail>) {
      _bufferLive(post);
    }
    return state.copyWith(
      sending: false,
      sendError: null,
      pendingAttachment: null,
    );
  }

  @override
  Future<void> close() async {
    await unsubscribe();
    await super.close();
  }
}
