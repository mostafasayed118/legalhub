import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/library/domain/legal_highlight.dart';
import 'package:legalhub/features/library/domain/library_user_data_gateway.dart';
import 'library_highlights_state.dart';

/// Every highlight the reader owns, newest first (ADR-0010).
class LibraryHighlightsCubit extends Cubit<LibraryHighlightsState>
    with ListLoadMixin<LegalHighlight, LibraryHighlightsState> {
  LibraryHighlightsCubit(this._gateway) : super(const LibraryHighlightsState());

  final LibraryUserDataGateway _gateway;

  @override
  ViewState<List<LegalHighlight>> viewOf(LibraryHighlightsState state) =>
      state.highlights;

  @override
  LibraryHighlightsState withView(
    LibraryHighlightsState state,
    ViewState<List<LegalHighlight>> view,
  ) => state.copyWith(highlights: view);

  Future<void> load() =>
      loadList(fetch: _gateway.listHighlights, dedupeInFlight: true);
}
