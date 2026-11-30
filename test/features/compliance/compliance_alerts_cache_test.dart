import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/compliance/domain/compliance_alert.dart';
import 'package:legalhub/features/compliance/domain/compliance_gateway.dart';
import 'package:legalhub/features/compliance/presentation/compliance_alerts_cubit.dart';

class _SpyComplianceGateway implements ComplianceAlertsGateway {
  int fetches = 0;

  @override
  Future<Result<List<ComplianceAlert>>> fetchAlerts({
    AlertStatus? status,
    AlertSeverity? severity,
  }) async {
    fetches++;
    return const Success<List<ComplianceAlert>>(<ComplianceAlert>[]);
  }

  @override
  Future<Result<String>> create(ComplianceAlertDraft draft) async {
    return const Result<String>.success('alert-new');
  }

  @override
  Future<Result<void>> acknowledge(String id) async {
    return const Success<void>(null);
  }

  @override
  Future<Result<void>> resolve(String id, {String? note}) async {
    return const Success<void>(null);
  }
}

void main() {
  group('ComplianceAlertsCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyComplianceGateway gateway = _SpyComplianceGateway();
      final ComplianceAlertsCubit cubit = ComplianceAlertsCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test(
      'an own write invalidates the cache and the reload re-reads',
      () async {
        final _SpyComplianceGateway gateway = _SpyComplianceGateway();
        final ComplianceAlertsCubit cubit = ComplianceAlertsCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetches, 1);

        final Object? error = await cubit.create(
          const ComplianceAlertDraft(
            organizationId: 'org-1',
            title: 'Cache invalidation',
            kind: AlertKind.deadline,
            severity: AlertSeverity.high,
          ),
        );
        expect(error, isNull);
        expect(gateway.fetches, 2);
      },
    );
  });
}
