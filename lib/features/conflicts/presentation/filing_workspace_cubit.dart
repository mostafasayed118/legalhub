import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/filing_workspace.dart';

class FilingWorkspaceState extends Equatable {
  const FilingWorkspaceState({
    this.view = const ViewLoading<FilingWorkspace>(),
  });

  final ViewState<FilingWorkspace> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo filing workspace.
class FilingWorkspaceCubit extends Cubit<FilingWorkspaceState> {
  FilingWorkspaceCubit(this._gateway) : super(const FilingWorkspaceState());

  final FilingWorkspaceGateway _gateway;

  Future<void> load() async {
    emit(const FilingWorkspaceState());
    try {
      final FilingWorkspace filing = await _gateway.load();
      emit(FilingWorkspaceState(view: ViewSuccess(filing)));
    } on Exception {
      emit(
        const FilingWorkspaceState(
          view: ViewError<FilingWorkspace>(
            AppError(
              code: 'filing_workspace_unavailable',
              userMessage: 'The filing workspace could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
