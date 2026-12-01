import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_executive_summary.dart';

class ConflictExecutiveSummaryState extends Equatable {
  const ConflictExecutiveSummaryState({
    this.view = const ViewLoading<ConflictExecutiveSummary>(),
  });

  final ViewState<ConflictExecutiveSummary> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo executive summary.
class ConflictExecutiveSummaryCubit
    extends Cubit<ConflictExecutiveSummaryState> {
  ConflictExecutiveSummaryCubit(this._gateway)
    : super(const ConflictExecutiveSummaryState());

  final ConflictExecutiveSummaryGateway _gateway;

  Future<void> load() async {
    emit(const ConflictExecutiveSummaryState());
    try {
      final ConflictExecutiveSummary summary = await _gateway.load();
      emit(ConflictExecutiveSummaryState(view: ViewSuccess(summary)));
    } on Exception {
      emit(
        const ConflictExecutiveSummaryState(
          view: ViewError<ConflictExecutiveSummary>(
            AppError(
              code: 'executive_summary_unavailable',
              userMessage: 'The executive summary could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
