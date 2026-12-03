import 'package:equatable/equatable.dart';

import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';

/// Immutable state of one discussion transcript.
///
/// [view] carries the loaded thread and its posts. There is no `sending`
/// flag: the composer appends locally and synchronously (`addPost`), so no
/// write can be in flight. The composer's local-only line is rendered from
/// the app posture, not from this state.
class DiscussionThreadState extends Equatable {
  const DiscussionThreadState({
    this.view = const ViewLoading<DiscussionThreadDetail>(),
  });

  final ViewState<DiscussionThreadDetail> view;

  DiscussionThreadState copyWith({ViewState<DiscussionThreadDetail>? view}) {
    return DiscussionThreadState(view: view ?? this.view);
  }

  @override
  List<Object?> get props => <Object?>[view];
}
