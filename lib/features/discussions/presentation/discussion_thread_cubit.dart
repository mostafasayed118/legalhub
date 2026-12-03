import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';
import '../domain/discussion_gateway.dart';
import 'discussion_thread_state.dart';

/// Owns one discussion transcript.
///
/// [load] fetches the tapped thread's posts on screen open. [addPost] is the
/// composer's **local-only** append: it mutates the emitted transcript and
/// never calls the gateway (the demo surface has no write path — the
/// compositor is not a messaging contract). A local row survives until the
/// cubit is disposed; leaving and reopening the thread returns the fake
/// seed.
class DiscussionThreadCubit extends Cubit<DiscussionThreadState> {
  DiscussionThreadCubit(this._gateway) : super(const DiscussionThreadState());

  final DiscussionGateway _gateway;

  /// In-flight guard: the initial state IS loading, so the flag
  /// distinguishes "loading in flight" from "not loaded yet"; duplicate
  /// calls while in flight are ignored.
  bool _loading = false;

  int _localSequence = 0;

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
        emit(state.copyWith(view: ViewSuccess<DiscussionThreadDetail>(detail)));
      case Failure<DiscussionThreadDetail>(error: final error):
        emit(
          state.copyWith(
            view: viewStateForFailure<DiscussionThreadDetail>(error),
          ),
        );
    }
  }

  /// Appends one reader-authored row to the loaded transcript.
  ///
  /// Returns false when the list is not loaded or the body is blank, so the
  /// composer keeps its draft. There is no network call and no persistence:
  /// the row exists only in this cubit's state (demo-only line).
  bool addPost(String body) {
    if (isClosed) {
      return false;
    }
    final String trimmed = body.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    final ViewState<DiscussionThreadDetail> current = state.view;
    if (current is! ViewSuccess<DiscussionThreadDetail>) {
      return false;
    }
    _localSequence += 1;
    final DiscussionPost post = DiscussionPost(
      id: '${current.data.thread.id}-local-$_localSequence',
      authorName: 'You',
      isOwnPost: true,
      sentAt: DateTime.now(),
      body: trimmed,
    );
    emit(
      state.copyWith(
        view: ViewSuccess<DiscussionThreadDetail>(
          DiscussionThreadDetail(
            thread: current.data.thread,
            posts: <DiscussionPost>[...current.data.posts, post],
          ),
        ),
      ),
    );
    return true;
  }
}
