import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_dashboard.dart';

class ResolutionDashboardState extends Equatable {
  const ResolutionDashboardState({
    this.view = const ViewLoading<ResolutionDashboard>(),
  });

  final ViewState<ResolutionDashboard> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo executive dashboard.
class ResolutionDashboardCubit extends Cubit<ResolutionDashboardState> {
  ResolutionDashboardCubit(this._gateway)
    : super(const ResolutionDashboardState());

  final ResolutionDashboardGateway _gateway;

  Future<void> load() async {
    emit(const ResolutionDashboardState());
    try {
      final ResolutionDashboard dashboard = await _gateway.load();
      emit(ResolutionDashboardState(view: ViewSuccess(dashboard)));
    } on Exception {
      emit(
        const ResolutionDashboardState(
          view: ViewError<ResolutionDashboard>(
            AppError(
              code: 'resolution_dashboard_unavailable',
              userMessage: 'The dashboard could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
