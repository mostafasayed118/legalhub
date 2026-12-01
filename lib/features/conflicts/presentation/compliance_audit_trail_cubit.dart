import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/domain/compliance_audit_trail.dart';

class ComplianceAuditTrailState extends Equatable {
  const ComplianceAuditTrailState({
    this.view = const ViewLoading<ComplianceAuditTrail>(),
    this.status,
  });

  final ViewState<ComplianceAuditTrail> view;

  /// The status filter; null shows every entry.
  final AuditStatus? status;

  List<AuditEntry> get entries {
    final ViewState<ComplianceAuditTrail> current = view;
    if (current is! ViewSuccess<ComplianceAuditTrail>) {
      return const <AuditEntry>[];
    }
    if (status == null) {
      return current.data.entries;
    }
    return current.data.entries
        .where((AuditEntry entry) => entry.status == status)
        .toList();
  }

  @override
  List<Object?> get props => <Object?>[view, status];
}

/// Loads the demo audit log and owns the status filter.
class ComplianceAuditTrailCubit extends Cubit<ComplianceAuditTrailState> {
  ComplianceAuditTrailCubit(this._gateway)
    : super(const ComplianceAuditTrailState());

  final ComplianceAuditTrailGateway _gateway;

  Future<void> load() async {
    emit(const ComplianceAuditTrailState());
    try {
      final ComplianceAuditTrail trail = await _gateway.load();
      emit(ComplianceAuditTrailState(view: ViewSuccess(trail)));
    } on Exception {
      emit(
        const ComplianceAuditTrailState(
          view: ViewError<ComplianceAuditTrail>(
            AppError(
              code: 'compliance_audit_unavailable',
              userMessage: 'The audit trail could not be loaded.',
            ),
          ),
        ),
      );
    }
  }

  void setStatus(AuditStatus? status) {
    emit(ComplianceAuditTrailState(view: state.view, status: status));
  }
}
