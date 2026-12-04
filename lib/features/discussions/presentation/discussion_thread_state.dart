import 'package:equatable/equatable.dart';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';

/// Immutable state of one discussion transcript.
///
/// [view] carries the loaded thread and its posts. [sending] is true while
/// an insert is in flight (the composer's button is disabled); a failed send
/// surfaces [sendError] inline on the composer and keeps the draft for a
/// retry. Both are cleared on the next attempt. The write surface is
/// **insert-only** — there is deliberately no edit/delete state
/// (D-LV1: no edit/delete/attachments/read-receipts).
class DiscussionThreadState extends Equatable {
  const DiscussionThreadState({
    this.view = const ViewLoading<DiscussionThreadDetail>(),
    this.sending = false,
    this.sendError,
  });

  final ViewState<DiscussionThreadDetail> view;

  /// True while a send is in flight (the composer's button is disabled).
  final bool sending;

  /// A failed send's typed error, cleared on the next send attempt. The
  /// composer maps it to localized copy at render time.
  final AppError? sendError;

  static const Object _unset = Object();

  DiscussionThreadState copyWith({
    ViewState<DiscussionThreadDetail>? view,
    bool? sending,
    Object? sendError = _unset,
  }) {
    return DiscussionThreadState(
      view: view ?? this.view,
      sending: sending ?? this.sending,
      sendError: identical(sendError, _unset)
          ? this.sendError
          : sendError as AppError?,
    );
  }

  @override
  List<Object?> get props => <Object?>[view, sending, sendError];
}
