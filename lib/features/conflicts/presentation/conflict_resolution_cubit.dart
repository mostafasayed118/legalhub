import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_resolution.dart';

class ConflictResolutionState extends Equatable {
  const ConflictResolutionState({
    this.view = const ViewLoading<ConflictResolutionOverview>(),
  });

  final ViewState<ConflictResolutionOverview> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo resolution overview (KPIs, queue, history).
class ConflictResolutionCubit extends Cubit<ConflictResolutionState> {
  ConflictResolutionCubit(this._gateway)
    : super(const ConflictResolutionState());

  final ConflictResolutionGateway _gateway;

  Future<void> load() async {
    emit(const ConflictResolutionState());
    try {
      final ConflictResolutionOverview overview = await _gateway.load();
      emit(ConflictResolutionState(view: ViewSuccess(overview)));
    } on Exception {
      emit(
        const ConflictResolutionState(
          view: ViewError<ConflictResolutionOverview>(
            AppError(
              code: 'conflict_resolution_unavailable',
              userMessage: 'The resolution overview could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
