import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/list_read_cache.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/library/domain/legal_document.dart';
import 'package:legalhub/features/library/domain/legal_enums.dart';
import 'package:legalhub/features/library/domain/library_gateway.dart';
import 'library_browse_state.dart';

/// Owns the library index: the document list and its category filter.
///
/// [load] reads the list for the active category; [setCategory] switches the
/// chip and reloads. The screen never calls the gateway directly — it renders
/// [LibraryBrowseState] and dispatches intents.
class LibraryBrowseCubit extends Cubit<LibraryBrowseState>
    with ListLoadMixin<LegalDocument, LibraryBrowseState> {
  LibraryBrowseCubit(this._gateway) : super(const LibraryBrowseState());

  final LibraryGateway _gateway;

  /// 45 s bounds cross-device staleness while serving a re-navigation from
  /// memory (the approvals reference). The category chip is the only
  /// server-side filter and is part of the key.
  final ListReadCache<Result<List<LegalDocument>>> _cache =
      ListReadCache<Result<List<LegalDocument>>>();

  @override
  ListReadCache<Result<List<LegalDocument>>>? get listCache => _cache;

  @override
  String? get listCacheKey => 'library_browse:$state.category';

  /// The category the current list was fetched with, so a settled load can
  /// detect that the chip moved on while it was in flight.
  LegalCategory? _loadedCategory;
  bool _hasLoaded = false;

  /// In-flight guard. The initial state IS loading, so a naive
  /// `if (loading) return` would abort the first load.
  bool _loading = false;

  @override
  ViewState<List<LegalDocument>> viewOf(LibraryBrowseState state) =>
      state.documents;

  @override
  LibraryBrowseState withView(
    LibraryBrowseState state,
    ViewState<List<LegalDocument>> view,
  ) => state.copyWith(documents: view);

  Future<void> load() async {
    if (isClosed || _loading) {
      return;
    }
    _loading = true;
    final LegalCategory? category = state.category;
    try {
      await loadList(
        fetch: () => _gateway.listDocuments(category: category),
        onSettled: () {
          _loadedCategory = category;
          _hasLoaded = true;
        },
      );
    } finally {
      // Reset on throw too: a blown read must not wedge the retry guard.
      _loading = false;
    }
    // The chip moved while this read was in flight: fetch the new one.
    if (_hasLoaded && state.category != _loadedCategory) {
      await load();
    }
  }

  /// Activates a taxonomy chip, or null for "All". Reloads when the selection
  /// actually changes; re-tapping the active chip is a no-op.
  Future<void> setCategory(LegalCategory? category) async {
    if (isClosed || state.category == category) {
      return;
    }
    emit(state.copyWith(category: category));
    await load();
  }
}
