import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/list_read_cache.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/documents/domain/document.dart';
import 'package:legalhub/features/documents/domain/document_gateway.dart';
import 'document_state.dart';

/// Owns the document-vault list surface (Phase 8, slice 8.1).
///
/// [load] fetches the synthetic document-metadata list on screen open (the
/// screen wires it after first frame, matching the roster/discovery/matters
/// pattern). Metadata only — nothing but the D-V4 surface ever crosses the
/// [DocumentGateway] boundary (D-V1/D-V2). Widgets render [DocumentState]
/// and dispatch intents; they never call the gateway directly.
class DocumentCubit extends Cubit<DocumentState>
    with ListLoadMixin<Document, DocumentState> {
  DocumentCubit(this._gateway) : super(const DocumentState());

  final DocumentGateway _gateway;

  /// 45 s bounds cross-device staleness while serving a re-navigation from
  /// memory (the approvals reference).
  final ListReadCache<Result<List<Document>>> _cache =
      ListReadCache<Result<List<Document>>>();

  @override
  ListReadCache<Result<List<Document>>>? get listCache => _cache;

  @override
  String? get listCacheKey => 'document';

  @override
  ViewState<List<Document>> viewOf(DocumentState state) => state.documents;

  @override
  DocumentState withView(DocumentState state, ViewState<List<Document>> view) =>
      state.copyWith(documents: view);

  /// Loads the synthetic document-metadata list. The initial state is
  /// already loading, so the first open never re-emits a redundant loading
  /// frame; a retry after an error re-enters loading. An empty list maps to
  /// [ViewEmpty]; a failure to [ViewError].
  Future<void> load() =>
      loadList(fetch: _gateway.fetchDocuments, dedupeInFlight: true);
}
