import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/shared_case.dart';

class SharedCaseState extends Equatable {
  const SharedCaseState({this.view = const ViewLoading<SharedCase>()});

  final ViewState<SharedCase> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo shared case workspace.
class SharedCaseCubit extends Cubit<SharedCaseState> {
  SharedCaseCubit(this._gateway) : super(const SharedCaseState());

  final SharedCaseGateway _gateway;

  Future<void> load() async {
    emit(const SharedCaseState());
    try {
      final SharedCase workspace = await _gateway.load();
      emit(SharedCaseState(view: ViewSuccess(workspace)));
    } on Exception {
      emit(
        const SharedCaseState(
          view: ViewError<SharedCase>(
            AppError(
              code: 'shared_case_unavailable',
              userMessage: 'The shared workspace could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
