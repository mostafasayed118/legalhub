import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_read_cache.dart';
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
  bool _inFlight = false;

  /// Optional short-TTL cache. Hosts invalidate it on every write they own.
  ListReadCache<Result<List<T>>>? get listCache => null;

  /// Identity of the current read (family + active filters).
  String? get listCacheKey => null;

  /// [dedupeInFlight] preserves the older `_loading`-guard cubits' contract:
  /// a second load while one is running is ignored instead of racing it.
  /// [onSettled] runs once for a fresh response (before its state is emitted)
  /// so hosts can keep load-scoped bookkeeping such as the active filter.
  Future<void> loadList({
    required Future<Result<List<T>>> Function() fetch,
    List<T> Function(List<T> items)? refine,
    bool dedupeInFlight = false,
    void Function()? onSettled,
  }) async {
    if (dedupeInFlight && (isClosed || _inFlight)) {
      return;
    }
    if (dedupeInFlight) {
      _inFlight = true;
    }
    final int request = ++_request;
    try {
      if (viewOf(state) is! ViewLoading<List<T>>) {
        emit(withView(state, ViewLoading<List<T>>()));
      }
      final ListReadCache<Result<List<T>>>? cache = listCache;
      final String? key = listCacheKey;
      final Result<List<T>> result = cache != null && key != null
          ? await cache.read(
              key,
              fetch,
              // A failure must stay retryable: never cache an error page.
              shouldCache: (Result<List<T>> value) => value is Success<List<T>>,
            )
          : await fetch();
      if (isClosed || request != _request) {
        return;
      }
      onSettled?.call();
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
    } finally {
      if (dedupeInFlight) {
        _inFlight = false;
      }
    }
  }
}
