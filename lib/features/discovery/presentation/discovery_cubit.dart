import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/app/legalhub_motion.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/list_read_cache.dart';
import 'package:legalhub/core/practice_area.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/discovery/domain/attorney.dart';
import 'package:legalhub/features/discovery/domain/attorney_gateway.dart';
import 'discovery_state.dart';

/// Owns the attorney-discovery search and profile surfaces (design §2).
///
/// [load] reads the directory (server-side [query], debounced on typing);
/// [updateQuery] and [setPracticeArea] narrow the current page locally; and
/// [loadProfile] reads one profile by id. Widgets render [DiscoveryState] and
/// dispatch intents; they never call the gateway directly.
class DiscoveryCubit extends Cubit<DiscoveryState>
    with ListLoadMixin<Attorney, DiscoveryState> {
  /// [initialPracticeArea] seeds the practice-area chip for a deep link from
  /// the home dashboard's practice-area cards (`/discovery?area=…`).
  DiscoveryCubit(this._gateway, {PracticeArea? initialPracticeArea})
    : super(DiscoveryState(practiceArea: initialPracticeArea));

  /// Typing pause before a server query runs. The local projection already
  /// filters the current page, so the debounce only controls re-fetching.
  static const Duration searchDebounce = LegalHubMotion.debounce;

  final AttorneyGateway _gateway;

  /// 45 s bounds cross-device staleness while serving a re-navigation from
  /// memory (the approvals reference). The key carries the server-side
  /// query verbatim (trimmed exactly as the fetch does).
  final ListReadCache<Result<List<Attorney>>> _cache =
      ListReadCache<Result<List<Attorney>>>();

  @override
  ListReadCache<Result<List<Attorney>>>? get listCache => _cache;

  @override
  String? get listCacheKey => 'discovery:${state.query.trim()}';

  /// In-flight guards. The initial list state IS loading, so a naive
  /// `if (loading) return` would abort the first load — these flags
  /// distinguish "request in flight" from "not loaded yet".
  bool _loading = false;
  bool _profileLoading = false;

  /// The query the current list was fetched with; used to decide whether a
  /// settled load needs a follow-up fetch for a newer query.
  String _loadedQuery = '';

  Timer? _debounce;

  @override
  ViewState<List<Attorney>> viewOf(DiscoveryState state) => state.attorneys;

  @override
  DiscoveryState withView(
    DiscoveryState state,
    ViewState<List<Attorney>> view,
  ) => state.copyWith(attorneys: view);

  /// Loads the directory for the current query. A retry after an error
  /// re-enters loading. Duplicate calls while in flight are ignored; if the
  /// query moved on meanwhile, the follow-up fetch is scheduled.
  Future<void> load() async {
    if (isClosed || _loading) {
      return;
    }
    _loading = true;
    final String query = state.query.trim();
    try {
      await loadList(
        fetch: () => _gateway.fetchAttorneys(query: query),
        onSettled: () => _loadedQuery = query,
      );
    } finally {
      // Reset on throw too: a blown read must not wedge the retry guard.
      _loading = false;
    }
    if (state.query.trim() != _loadedQuery) {
      _scheduleSearch();
    }
  }

  /// Loads one profile by id for the detail surface. A `not_found` failure
  /// maps to [ViewEmpty] (the localized not-found copy); denials/outages keep
  /// their typed state.
  Future<void> loadProfile(String id) async {
    if (isClosed || _profileLoading) {
      return;
    }
    _profileLoading = true;
    if (state.profile is! ViewLoading<Attorney>) {
      emit(state.copyWith(profile: const ViewLoading<Attorney>()));
    }
    final Result<Attorney> result;
    try {
      result = await _gateway.fetchAttorney(id);
    } finally {
      // Reset on throw too: a blown profile read must not wedge the retry.
      _profileLoading = false;
    }
    if (isClosed) {
      return;
    }
    switch (result) {
      case Success<Attorney>(value: final Attorney attorney):
        emit(state.copyWith(profile: ViewSuccess<Attorney>(attorney)));
      case Failure<Attorney>(error: final AppError error):
        emit(
          state.copyWith(
            profile: error.code == 'attorney_not_found'
                ? const ViewEmpty<Attorney>()
                : viewStateForFailure<Attorney>(error),
          ),
        );
    }
  }

  /// Stores the free-text search query verbatim (trimming happens at the
  /// gateway boundary) and schedules the debounced server query.
  void updateQuery(String query) {
    if (isClosed || query == state.query) {
      return;
    }
    emit(state.copyWith(query: query));
    _scheduleSearch();
  }

  /// Activates a practice-area filter chip, or null for "All".
  void setPracticeArea(PracticeArea? area) {
    if (isClosed) {
      return;
    }
    emit(state.copyWith(practiceArea: area));
  }

  void _scheduleSearch() {
    _debounce?.cancel();
    _debounce = Timer(searchDebounce, () {
      if (isClosed || state.query.trim() == _loadedQuery) {
        return;
      }
      load();
    });
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
