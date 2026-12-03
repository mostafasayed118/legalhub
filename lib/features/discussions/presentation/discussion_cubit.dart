import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';

import '../domain/discussion.dart';
import '../domain/discussion_gateway.dart';
import 'discussion_state.dart';

/// Owns the discussion-list surface.
///
/// [load] fetches the three synthetic threads on screen open (wired after the
/// first frame, matching the thread-list/vault pattern). Widgets render
/// [DiscussionState] and dispatch intents; they never call the gateway
/// directly.
class DiscussionCubit extends Cubit<DiscussionState>
    with ListLoadMixin<DiscussionThread, DiscussionState> {
  DiscussionCubit(this._gateway) : super(const DiscussionState());

  final DiscussionGateway _gateway;

  @override
  ViewState<List<DiscussionThread>> viewOf(DiscussionState state) =>
      state.threads;

  @override
  DiscussionState withView(
    DiscussionState state,
    ViewState<List<DiscussionThread>> view,
  ) => state.copyWith(threads: view);

  Future<void> load() =>
      loadList(fetch: _gateway.fetchThreads, dedupeInFlight: true);
}
