import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/citation_manager.dart';

class CitationManagerState extends Equatable {
  const CitationManagerState({
    this.view = const ViewLoading<CitationManager>(),
    this.query = '',
    this.authority,
    this.signal,
  });

  final ViewState<CitationManager> view;
  final String query;
  final CitationAuthority? authority;
  final CitationSignal? signal;

  /// The entries matching the query and both filters.
  List<CitationEntry> get entries {
    final ViewState<CitationManager> snapshot = view;
    if (snapshot is! ViewSuccess<CitationManager>) {
      return const <CitationEntry>[];
    }
    final String needle = query.trim().toLowerCase();
    return snapshot.data.entries
        .where(
          (CitationEntry entry) =>
              (authority == null || entry.authority == authority) &&
              (signal == null || entry.signal == signal) &&
              (needle.isEmpty ||
                  entry.caseName.toLowerCase().contains(needle) ||
                  entry.citation.toLowerCase().contains(needle)),
        )
        .toList(growable: false);
  }

  int get total {
    final ViewState<CitationManager> snapshot = view;
    return snapshot is ViewSuccess<CitationManager>
        ? snapshot.data.entries.length
        : 0;
  }

  CitationManagerState copyWith({
    ViewState<CitationManager>? view,
    String? query,
    CitationAuthority? authority,
    CitationSignal? signal,
    bool clearAuthority = false,
    bool clearSignal = false,
  }) {
    return CitationManagerState(
      view: view ?? this.view,
      query: query ?? this.query,
      authority: clearAuthority ? null : (authority ?? this.authority),
      signal: clearSignal ? null : (signal ?? this.signal),
    );
  }

  @override
  List<Object?> get props => <Object?>[view, query, authority, signal];
}

/// Loads the demo citation table and applies the local filters.
class CitationManagerCubit extends Cubit<CitationManagerState> {
  CitationManagerCubit(this._gateway) : super(const CitationManagerState());

  final CitationManagerGateway _gateway;

  Future<void> load() async {
    emit(const CitationManagerState());
    try {
      final CitationManager manager = await _gateway.load();
      emit(CitationManagerState(view: ViewSuccess(manager)));
    } on Exception {
      emit(
        const CitationManagerState(
          view: ViewError<CitationManager>(
            AppError(
              code: 'citation_manager_unavailable',
              userMessage: 'The citation manager could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void search(String query) => emit(state.copyWith(query: query));

  void setAuthority(CitationAuthority? authority) => emit(
    state.copyWith(authority: authority, clearAuthority: authority == null),
  );

  void setSignal(CitationSignal? signal) =>
      emit(state.copyWith(signal: signal, clearSignal: signal == null));
}
