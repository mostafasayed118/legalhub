import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/risk_dashboard.dart';

class RiskDashboardState extends Equatable {
  const RiskDashboardState({this.view = const ViewLoading<RiskDashboard>()});

  final ViewState<RiskDashboard> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo risk dashboard.
class RiskDashboardCubit extends Cubit<RiskDashboardState> {
  RiskDashboardCubit(this._gateway) : super(const RiskDashboardState());

  final RiskDashboardGateway _gateway;

  Future<void> load() async {
    emit(const RiskDashboardState());
    try {
      final RiskDashboard dashboard = await _gateway.load();
      emit(RiskDashboardState(view: ViewSuccess(dashboard)));
    } on Exception {
      emit(
        const RiskDashboardState(
          view: ViewError<RiskDashboard>(
            AppError(
              code: 'risk_dashboard_unavailable',
              userMessage: 'The risk dashboard could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
