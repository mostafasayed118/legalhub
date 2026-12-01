import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_analytics.dart';

class ConflictAnalyticsState extends Equatable {
  const ConflictAnalyticsState({
    this.view = const ViewLoading<ConflictAnalytics>(),
  });

  final ViewState<ConflictAnalytics> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo analytics report.
class ConflictAnalyticsCubit extends Cubit<ConflictAnalyticsState> {
  ConflictAnalyticsCubit(this._gateway) : super(const ConflictAnalyticsState());

  final ConflictAnalyticsGateway _gateway;

  Future<void> load() async {
    emit(const ConflictAnalyticsState());
    try {
      final ConflictAnalytics analytics = await _gateway.load();
      emit(ConflictAnalyticsState(view: ViewSuccess(analytics)));
    } on Exception {
      emit(
        const ConflictAnalyticsState(
          view: ViewError<ConflictAnalytics>(
            AppError(
              code: 'conflict_analytics_unavailable',
              userMessage: 'The analytics report could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
