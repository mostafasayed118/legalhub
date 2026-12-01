import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/legal_draft.dart';

class LegalDraftState extends Equatable {
  const LegalDraftState({this.view = const ViewLoading<LegalDraft>()});

  final ViewState<LegalDraft> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo draft workspace.
class LegalDraftCubit extends Cubit<LegalDraftState> {
  LegalDraftCubit(this._gateway) : super(const LegalDraftState());

  final LegalDraftGateway _gateway;

  Future<void> load() async {
    emit(const LegalDraftState());
    try {
      final LegalDraft draft = await _gateway.load();
      emit(LegalDraftState(view: ViewSuccess(draft)));
    } on Exception {
      emit(
        const LegalDraftState(
          view: ViewError<LegalDraft>(
            AppError(
              code: 'legal_draft_unavailable',
              userMessage: 'The draft workspace could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
