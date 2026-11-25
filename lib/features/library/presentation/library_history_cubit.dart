import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/library/domain/library_user_data_gateway.dart';
import 'package:legalhub/features/library/domain/reading_history_entry.dart';
import 'library_history_state.dart';

/// The reader's recent articles, and the one destructive action in the library
/// (ADR-0010).
class LibraryHistoryCubit extends Cubit<LibraryHistoryState>
    with ListLoadMixin<ReadingHistoryEntry, LibraryHistoryState> {
  LibraryHistoryCubit(this._gateway) : super(const LibraryHistoryState());

  final LibraryUserDataGateway _gateway;

  @override
  ViewState<List<ReadingHistoryEntry>> viewOf(LibraryHistoryState state) =>
      state.history;

  @override
  LibraryHistoryState withView(
    LibraryHistoryState state,
    ViewState<List<ReadingHistoryEntry>> view,
  ) => state.copyWith(history: view);

  Future<void> load() =>
      loadList(fetch: _gateway.listHistory, dedupeInFlight: true);

  /// Clears the history. The caller has already confirmed; this method never
  /// asks again, and it re-reads afterwards so the list reflects the server
  /// rather than an optimistic guess about a destructive action.
  Future<void> clear() async {
    if (isClosed || state.clearing) {
      return;
    }
    emit(state.copyWith(clearing: true, clearError: true));
    final Result<int> result = await _gateway.clearHistory();
    if (isClosed) {
      return;
    }
    switch (result) {
      case Success<int>():
        emit(
          state.copyWith(
            clearing: false,
            history: const ViewEmpty<List<ReadingHistoryEntry>>(),
          ),
        );
      case Failure<int>(error: final AppError error):
        emit(state.copyWith(clearing: false, lastError: error));
    }
  }

  void acknowledgeError() {
    if (!isClosed && state.lastError != null) {
      emit(state.copyWith(clearError: true));
    }
  }
}
