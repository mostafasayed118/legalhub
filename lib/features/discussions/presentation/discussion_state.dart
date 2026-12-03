import 'package:equatable/equatable.dart';

import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';

/// Immutable state of the discussion-list surface.
///
/// [threads] holds the synthetic list load lifecycle using the shared
/// [ViewState] vocabulary (loading / success / empty / error+retry). There is
/// deliberately no filter or search field — the surface mirrors the design's
/// three-thread list exactly.
class DiscussionState extends Equatable {
  const DiscussionState({
    this.threads = const ViewLoading<List<DiscussionThread>>(),
  });

  final ViewState<List<DiscussionThread>> threads;

  DiscussionState copyWith({ViewState<List<DiscussionThread>>? threads}) {
    return DiscussionState(threads: threads ?? this.threads);
  }

  @override
  List<Object?> get props => <Object?>[threads];
}
