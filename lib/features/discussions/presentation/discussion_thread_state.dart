import 'package:equatable/equatable.dart';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';

/// Immutable state of one discussion transcript.
///
/// [view] carries the loaded thread and its posts. [sending] is true while
/// an insert is in flight (the composer's button is disabled); a failed send
/// surfaces [sendError] inline on the composer and keeps the draft for a
/// retry. Both are cleared on the next attempt.
///
/// W2 (2026-12-05) adds the attachment picker's state —
/// [attachmentsLoading], [attachmentsError] and [attachments] — plus the one
/// [pendingAttachment] the composer links on the next send. The picked file
/// is cleared only after an accepted send; a failure keeps it for retry (the
/// same draft rule the body follows).
class DiscussionThreadState extends Equatable {
  const DiscussionThreadState({
    this.view = const ViewLoading<DiscussionThreadDetail>(),
    this.sending = false,
    this.sendError,
    this.attachmentsLoading = false,
    this.attachmentsError,
    this.attachments = const <DiscussionAttachment>[],
    this.pendingAttachment,
  });

  final ViewState<DiscussionThreadDetail> view;

  /// True while a send is in flight (the composer's button is disabled).
  final bool sending;

  /// A failed send's typed error, cleared on the next send attempt. The
  /// composer maps it to localized copy at render time.
  final AppError? sendError;

  /// True while the picker's file list is loading.
  final bool attachmentsLoading;

  /// A failed picker load's typed error, cleared on the next attempt. The
  /// sheet maps it to localized copy at render time.
  final AppError? attachmentsError;

  /// The thread matter's existing files, as the picker lists them.
  final List<DiscussionAttachment> attachments;

  /// The file the composer will link on the next send, or null.
  final DiscussionAttachment? pendingAttachment;

  /// The loaded thread's participant roster — the mention picker's source
  /// (W3). Empty while loading, on error, or when the thread has no roster.
  List<String> get participants {
    final ViewState<DiscussionThreadDetail> current = view;
    return current is ViewSuccess<DiscussionThreadDetail>
        ? current.data.thread.participants
        : const <String>[];
  }

  static const Object _unset = Object();

  DiscussionThreadState copyWith({
    ViewState<DiscussionThreadDetail>? view,
    bool? sending,
    Object? sendError = _unset,
    bool? attachmentsLoading,
    Object? attachmentsError = _unset,
    List<DiscussionAttachment>? attachments,
    Object? pendingAttachment = _unset,
  }) {
    return DiscussionThreadState(
      view: view ?? this.view,
      sending: sending ?? this.sending,
      sendError: identical(sendError, _unset)
          ? this.sendError
          : sendError as AppError?,
      attachmentsLoading: attachmentsLoading ?? this.attachmentsLoading,
      attachmentsError: identical(attachmentsError, _unset)
          ? this.attachmentsError
          : attachmentsError as AppError?,
      attachments: attachments ?? this.attachments,
      pendingAttachment: identical(pendingAttachment, _unset)
          ? this.pendingAttachment
          : pendingAttachment as DiscussionAttachment?,
    );
  }

  @override
  List<Object?> get props => <Object?>[
    view,
    sending,
    sendError,
    attachmentsLoading,
    attachmentsError,
    attachments,
    pendingAttachment,
  ];
}
