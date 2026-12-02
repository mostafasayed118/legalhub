import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_compliance_audit_trail_gateway.dart';
import 'package:legalhub/features/conflicts/domain/compliance_audit_trail.dart';
import 'package:legalhub/features/conflicts/presentation/compliance_audit_trail_cubit.dart';

void main() {
  group('ComplianceAuditTrailCubit', () {
    test('load exposes the counters and the four entries', () async {
      final ComplianceAuditTrailCubit cubit = ComplianceAuditTrailCubit(
        FakeComplianceAuditTrailGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<ComplianceAuditTrail>>());
      final ComplianceAuditTrail trail =
          (cubit.state.view as ViewSuccess<ComplianceAuditTrail>).data;
      expect(trail.eventsToday, 1284);
      expect(trail.waiverApprovals, 42);
      expect(trail.flaggedConflicts, 3);
      expect(trail.systemOverrides, 1);
      expect(trail.entries, hasLength(4));
      expect(cubit.state.entries, hasLength(4));
    });

    test('the status filter narrows the log', () async {
      final ComplianceAuditTrailCubit cubit = ComplianceAuditTrailCubit(
        FakeComplianceAuditTrailGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setStatus(AuditStatus.flagged);
      expect(cubit.state.entries, hasLength(1));
      expect(
        cubit.state.entries.single.action,
        'Conflict Flag Triggered: Adverse Entity Match',
      );

      cubit.setStatus(AuditStatus.verified);
      expect(cubit.state.entries, hasLength(2));

      cubit.setStatus(AuditStatus.overridden);
      expect(cubit.state.entries, hasLength(1));

      cubit.setStatus(null);
      expect(cubit.state.entries, hasLength(4));
    });

    test('a gateway failure yields ViewError', () async {
      final ComplianceAuditTrailCubit cubit = ComplianceAuditTrailCubit(
        _ThrowingAuditGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<ComplianceAuditTrail>>());
      expect(cubit.state.entries, isEmpty);
    });
  });
}

class _ThrowingAuditGateway implements ComplianceAuditTrailGateway {
  @override
  Future<ComplianceAuditTrail> load() async => throw Exception('provider down');
}
