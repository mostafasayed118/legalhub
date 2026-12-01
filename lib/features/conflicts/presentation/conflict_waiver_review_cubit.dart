import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// State for one waiver review: the loaded row plus the decision in flight.
class ConflictWaiverReviewState extends Equatable {
  const ConflictWaiverReviewState({
    this.view = const ViewLoading<ConflictWaiver>(),
    this.submitting = false,
  });

  final ViewState<ConflictWaiver> view;
  final bool submitting;

  ConflictWaiverReviewState copyWith({
    ViewState<ConflictWaiver>? view,
    bool? submitting,
  }) {
    return ConflictWaiverReviewState(
      view: view ?? this.view,
      submitting: submitting ?? this.submitting,
    );
  }

  @override
  List<Object?> get props => <Object?>[view, submitting];
}

/// Loads one waiver and applies the approve / request-info decision.
class ConflictWaiverReviewCubit extends Cubit<ConflictWaiverReviewState> {
  ConflictWaiverReviewCubit(this._gateway)
    : super(const ConflictWaiverReviewState());

  final ConflictWaiverGateway _gateway;

  Future<void> load(String id) async {
    emit(const ConflictWaiverReviewState());
    try {
      final ConflictWaiver? waiver = await _gateway.find(id);
      emit(
        ConflictWaiverReviewState(
          view: waiver == null
              ? const ViewEmpty<ConflictWaiver>()
              : ViewSuccess<ConflictWaiver>(waiver),
        ),
      );
    } on Exception {
      emit(
        const ConflictWaiverReviewState(
          view: ViewError<ConflictWaiver>(
            AppError(
              code: 'conflict_waiver_unavailable',
              userMessage: 'The waiver could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  /// Returns the decided waiver, or null when the row is not loaded or the
  /// decision failed.
  Future<ConflictWaiver?> decide({required bool approve}) async {
    final ViewState<ConflictWaiver> snapshot = state.view;
    if (snapshot is! ViewSuccess<ConflictWaiver> || state.submitting) {
      return null;
    }
    emit(state.copyWith(submitting: true));
    try {
      final ConflictWaiver? decided = await _gateway.decide(
        snapshot.data.id,
        approve: approve,
      );
      emit(
        state.copyWith(
          view: decided == null
              ? const ViewEmpty<ConflictWaiver>()
              : ViewSuccess<ConflictWaiver>(decided),
          submitting: false,
        ),
      );
      return decided;
    } on Exception {
      emit(state.copyWith(submitting: false));
      return null;
    }
  }
}
