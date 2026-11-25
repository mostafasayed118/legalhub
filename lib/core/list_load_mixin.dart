import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/state/view_state.dart';

/// One list-load implementation shared by every list Cubit (audit Fix 3).
///
/// Keeps each Cubit's own state type: the host supplies only how to read and
/// replace its [ViewState] slot. The monotonic request id, the stale/closed
/// guards and the success/empty/failure mapping live here once, so a fix to
/// the load contract lands everywhere instead of in 4 of 20 cubits.
mixin ListLoadMixin<T, S> on Cubit<S> {
  /// Reads this cubit's list-view slot.
  ViewState<List<T>> viewOf(S state);

  /// Returns a copy of [state] with its list-view slot replaced by [view].
  S withView(S state, ViewState<List<T>> view);

  int _request = 0;

  Future<void> loadList({
    required Future<Result<List<T>>> Function() fetch,
    List<T> Function(List<T> items)? refine,
  }) async {
    final int request = ++_request;
    if (viewOf(state) is! ViewLoading<List<T>>) {
      emit(withView(state, ViewLoading<List<T>>()));
    }
    final Result<List<T>> result = await fetch();
    if (isClosed || request != _request) {
      return;
    }
    emit(
      withView(state, switch (result) {
        Success<List<T>>(value: final List<T> items) =>
          items.isEmpty
              ? ViewEmpty<List<T>>()
              : ViewSuccess<List<T>>(refine == null ? items : refine(items)),
        Failure<List<T>>(error: final error) => viewStateForFailure<List<T>>(
          error,
        ),
      }),
    );
  }
}
