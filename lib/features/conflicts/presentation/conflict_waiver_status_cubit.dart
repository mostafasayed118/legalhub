import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// State for `/conflicts/waivers`: the full list plus the active status
/// filter. Filtering is presentation-side so "Showing N of M" stays honest.
class ConflictWaiverStatusState extends Equatable {
  const ConflictWaiverStatusState({
    this.view = const ViewLoading<List<ConflictWaiver>>(),
    this.filter,
  });

  final ViewState<List<ConflictWaiver>> view;
  final WaiverStatus? filter;

  /// The rows matching [filter] when the list loaded; empty otherwise.
  List<ConflictWaiver> get waivers {
    final ViewState<List<ConflictWaiver>> snapshot = view;
    if (snapshot is! ViewSuccess<List<ConflictWaiver>>) {
      return const <ConflictWaiver>[];
    }
    if (filter == null) {
      return snapshot.data;
    }
    return snapshot.data
        .where((ConflictWaiver waiver) => waiver.status == filter)
        .toList(growable: false);
  }

  /// Total active waivers in the loaded snapshot.
  int get total {
    final ViewState<List<ConflictWaiver>> snapshot = view;
    return snapshot is ViewSuccess<List<ConflictWaiver>>
        ? snapshot.data.length
        : 0;
  }

  ConflictWaiverStatusState copyWith({
    ViewState<List<ConflictWaiver>>? view,
    WaiverStatus? filter,
    bool clearFilter = false,
  }) {
    return ConflictWaiverStatusState(
      view: view ?? this.view,
      filter: clearFilter ? null : (filter ?? this.filter),
    );
  }

  @override
  List<Object?> get props => <Object?>[view, filter];
}

/// Loads the demo waiver list and applies the status filter locally.
class ConflictWaiverStatusCubit extends Cubit<ConflictWaiverStatusState> {
  ConflictWaiverStatusCubit(this._gateway)
    : super(const ConflictWaiverStatusState());

  final ConflictWaiverGateway _gateway;

  Future<void> load() async {
    emit(state.copyWith(view: const ViewLoading<List<ConflictWaiver>>()));
    try {
      final List<ConflictWaiver> rows = await _gateway.list();
      emit(
        state.copyWith(
          view: rows.isEmpty
              ? const ViewEmpty<List<ConflictWaiver>>()
              : ViewSuccess<List<ConflictWaiver>>(rows),
        ),
      );
    } on Exception {
      emit(
        state.copyWith(
          view: const ViewError<List<ConflictWaiver>>(
            AppError(
              code: 'conflict_waivers_unavailable',
              userMessage: 'Conflict waivers could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  /// Null selects "All". Selecting the active filter is a no-op.
  void setFilter(WaiverStatus? filter) {
    if (state.filter == filter) {
      return;
    }
    emit(state.copyWith(filter: filter, clearFilter: filter == null));
  }
}
