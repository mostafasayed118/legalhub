import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/advanced_analytics.dart';

class AdvancedAnalyticsState extends Equatable {
  const AdvancedAnalyticsState({
    this.view = const ViewLoading<AnalyticsOverview>(),
    this.period = AnalyticsPeriod.monthly,
  });

  final ViewState<AnalyticsOverview> view;
  final AnalyticsPeriod period;

  @override
  List<Object?> get props => <Object?>[view, period];
}

/// Loads the demo analytics snapshot and owns the period switch.
class AdvancedAnalyticsCubit extends Cubit<AdvancedAnalyticsState> {
  AdvancedAnalyticsCubit(this._gateway) : super(const AdvancedAnalyticsState());

  final AdvancedAnalyticsGateway _gateway;

  Future<void> load() async {
    emit(const AdvancedAnalyticsState());
    try {
      final AnalyticsOverview overview = await _gateway.load();
      emit(AdvancedAnalyticsState(view: ViewSuccess(overview)));
    } on Exception {
      emit(
        const AdvancedAnalyticsState(
          view: ViewError<AnalyticsOverview>(
            AppError(
              code: 'advanced_analytics_unavailable',
              userMessage: 'The analytics overview could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void setPeriod(AnalyticsPeriod period) {
    emit(AdvancedAnalyticsState(view: state.view, period: period));
  }
}
