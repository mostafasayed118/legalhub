import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/case_portfolio.dart';

class CasePortfolioState extends Equatable {
  const CasePortfolioState({this.view = const ViewLoading<CasePortfolio>()});

  final ViewState<CasePortfolio> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo case-management portfolio.
class CasePortfolioCubit extends Cubit<CasePortfolioState> {
  CasePortfolioCubit(this._gateway) : super(const CasePortfolioState());

  final CasePortfolioGateway _gateway;

  Future<void> load() async {
    emit(const CasePortfolioState());
    try {
      final CasePortfolio portfolio = await _gateway.load();
      emit(CasePortfolioState(view: ViewSuccess(portfolio)));
    } on Exception {
      emit(
        const CasePortfolioState(
          view: ViewError<CasePortfolio>(
            AppError(
              code: 'case_portfolio_unavailable',
              userMessage: 'The case portfolio could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
