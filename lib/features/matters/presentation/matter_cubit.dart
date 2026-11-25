import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/matters/domain/matter.dart';
import 'package:legalhub/features/matters/domain/matter_gateway.dart';
import 'matter_state.dart';

/// Owns the matter dashboard list surface (Phase 7, slice 7.1).
///
/// [load] fetches the synthetic list on screen open (the screen wires it
/// after first frame, matching the roster/discovery pattern); [setStatus]
/// narrows the list client-side (owner decision D-M5) — the filtering is a
/// pure state projection ([MatterState.visibleMatters]), so no server search
/// RPC exists. Widgets render [MatterState] and dispatch intents; they never
/// call the gateway directly.
class MatterCubit extends Cubit<MatterState>
    with ListLoadMixin<Matter, MatterState> {
  MatterCubit(this._gateway) : super(const MatterState());

  final MatterGateway _gateway;

  @override
  ViewState<List<Matter>> viewOf(MatterState state) => state.matters;

  @override
  MatterState withView(MatterState state, ViewState<List<Matter>> view) =>
      state.copyWith(matters: view);

  /// Loads the synthetic matter list. The initial state is already loading,
  /// so the first open never re-emits a redundant loading frame; a retry
  /// after an error re-enters loading. An empty list maps to [ViewEmpty]; a
  /// failure to [ViewError] with the draft filter untouched.
  Future<void> load() =>
      loadList(fetch: _gateway.fetchMatters, dedupeInFlight: true);

  /// Activates a lifecycle-status filter chip, or null for "All".
  void setStatus(MatterStatus? status) {
    if (isClosed) {
      return;
    }
    emit(state.copyWith(status: status));
  }
}
