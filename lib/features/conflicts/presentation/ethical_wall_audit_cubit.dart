import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/ethical_wall_audit.dart';

class EthicalWallAuditState extends Equatable {
  const EthicalWallAuditState({
    this.view = const ViewLoading<EthicalWallAudit>(),
  });

  final ViewState<EthicalWallAudit> view;

  @override
  List<Object?> get props => <Object?>[view];
}

/// Loads the demo wall audit.
class EthicalWallAuditCubit extends Cubit<EthicalWallAuditState> {
  EthicalWallAuditCubit(this._gateway) : super(const EthicalWallAuditState());

  final EthicalWallAuditGateway _gateway;

  Future<void> load() async {
    emit(const EthicalWallAuditState());
    try {
      final EthicalWallAudit audit = await _gateway.load();
      emit(EthicalWallAuditState(view: ViewSuccess(audit)));
    } on Exception {
      emit(
        const EthicalWallAuditState(
          view: ViewError<EthicalWallAudit>(
            AppError(
              code: 'ethical_wall_audit_unavailable',
              userMessage: 'The wall audit could not be loaded.',
            ),
          ),
        ),
      );
    }
  }
}
