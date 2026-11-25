import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/library/domain/legal_bookmark.dart';
import 'package:legalhub/features/library/domain/library_user_data_gateway.dart';
import 'library_bookmarks_state.dart';

/// The reader's saved bookmarks, newest first (ADR-0010).
class LibraryBookmarksCubit extends Cubit<LibraryBookmarksState>
    with ListLoadMixin<LegalBookmark, LibraryBookmarksState> {
  LibraryBookmarksCubit(this._gateway) : super(const LibraryBookmarksState());

  final LibraryUserDataGateway _gateway;

  @override
  ViewState<List<LegalBookmark>> viewOf(LibraryBookmarksState state) =>
      state.bookmarks;

  @override
  LibraryBookmarksState withView(
    LibraryBookmarksState state,
    ViewState<List<LegalBookmark>> view,
  ) => state.copyWith(bookmarks: view);

  Future<void> load() =>
      loadList(fetch: _gateway.listBookmarks, dedupeInFlight: true);
}
