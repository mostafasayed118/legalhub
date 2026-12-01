import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/regulatory_filings.dart';

enum FilingsSort { latest, dueSoonest, urgentOnly }

class RegulatoryFilingsState extends Equatable {
  const RegulatoryFilingsState({
    this.view = const ViewLoading<RegulatoryFilings>(),
    this.agency,
    this.sort = FilingsSort.latest,
  });

  final ViewState<RegulatoryFilings> view;
  final String? agency;
  final FilingsSort sort;

  /// The filings after the agency filter and the selected sort.
  List<RegulatoryFiling> get entries {
    final ViewState<RegulatoryFilings> current = view;
    if (current is! ViewSuccess<RegulatoryFilings>) {
      return const <RegulatoryFiling>[];
    }
    List<RegulatoryFiling> filings = current.data.filings;
    if (agency != null) {
      filings = filings
          .where((RegulatoryFiling filing) => filing.agency == agency)
          .toList();
    }
    if (sort == FilingsSort.urgentOnly) {
      filings = filings
          .where(
            (RegulatoryFiling filing) => filing.status == FilingStatus.flagged,
          )
          .toList();
    } else if (sort == FilingsSort.dueSoonest) {
      filings = List<RegulatoryFiling>.of(filings)
        ..sort((RegulatoryFiling a, RegulatoryFiling b) {
          int rank(FilingStatus status) => switch (status) {
            FilingStatus.flagged => 0,
            FilingStatus.inProgress => 1,
            FilingStatus.submitted => 2,
          };
          return rank(a.status).compareTo(rank(b.status));
        });
    }
    return filings;
  }

  @override
  List<Object?> get props => <Object?>[view, agency, sort];
}

/// Loads the demo filings queue and owns the agency filter and sort.
class RegulatoryFilingsCubit extends Cubit<RegulatoryFilingsState> {
  RegulatoryFilingsCubit(this._gateway) : super(const RegulatoryFilingsState());

  final RegulatoryFilingsGateway _gateway;

  Future<void> load() async {
    emit(const RegulatoryFilingsState());
    try {
      final RegulatoryFilings filings = await _gateway.load();
      emit(RegulatoryFilingsState(view: ViewSuccess(filings)));
    } on Exception {
      emit(
        const RegulatoryFilingsState(
          view: ViewError<RegulatoryFilings>(
            AppError(
              code: 'regulatory_filings_unavailable',
              userMessage: 'The filings dashboard could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void setAgency(String? agency) {
    emit(
      RegulatoryFilingsState(
        view: state.view,
        agency: agency,
        sort: state.sort,
      ),
    );
  }

  void setSort(FilingsSort sort) {
    emit(
      RegulatoryFilingsState(
        view: state.view,
        agency: state.agency,
        sort: sort,
      ),
    );
  }
}
