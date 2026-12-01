import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/statutory_research.dart';

class StatutoryResearchState extends Equatable {
  const StatutoryResearchState({
    this.view = const ViewLoading<StatutoryResearch>(),
    this.query = '',
  });

  final ViewState<StatutoryResearch> view;
  final String query;

  /// The results matching [query] over the case name, citation and quote.
  List<ResearchResult> get results {
    final ViewState<StatutoryResearch> snapshot = view;
    if (snapshot is! ViewSuccess<StatutoryResearch>) {
      return const <ResearchResult>[];
    }
    final String needle = query.trim().toLowerCase();
    if (needle.isEmpty) {
      return snapshot.data.results;
    }
    return snapshot.data.results
        .where(
          (ResearchResult result) =>
              result.caseName.toLowerCase().contains(needle) ||
              result.citation.toLowerCase().contains(needle) ||
              result.quote.toLowerCase().contains(needle),
        )
        .toList(growable: false);
  }

  StatutoryResearchState copyWith({
    ViewState<StatutoryResearch>? view,
    String? query,
  }) {
    return StatutoryResearchState(
      view: view ?? this.view,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => <Object?>[view, query];
}

/// Loads the demo research results and filters them by the search query.
class StatutoryResearchCubit extends Cubit<StatutoryResearchState> {
  StatutoryResearchCubit(this._gateway) : super(const StatutoryResearchState());

  final StatutoryResearchGateway _gateway;

  Future<void> load() async {
    emit(const StatutoryResearchState());
    try {
      final StatutoryResearch research = await _gateway.load();
      emit(StatutoryResearchState(view: ViewSuccess(research)));
    } on Exception {
      emit(
        const StatutoryResearchState(
          view: ViewError<StatutoryResearch>(
            AppError(
              code: 'statutory_research_unavailable',
              userMessage: 'The research browser could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void search(String query) {
    emit(state.copyWith(query: query));
  }
}
