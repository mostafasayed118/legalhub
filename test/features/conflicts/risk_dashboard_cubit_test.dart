import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_risk_dashboard_gateway.dart';
import 'package:legalhub/features/conflicts/domain/risk_dashboard.dart';
import 'package:legalhub/features/conflicts/presentation/risk_dashboard_cubit.dart';

void main() {
  group('RiskDashboardCubit', () {
    test('load exposes the KPIs, distribution, pipeline and alerts', () async {
      final RiskDashboardCubit cubit = RiskDashboardCubit(
        FakeRiskDashboardGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<RiskDashboard>>());
      final RiskDashboard dashboard =
          (cubit.state.view as ViewSuccess<RiskDashboard>).data;
      expect(dashboard.kpis.activeWaivers, 12);
      expect(dashboard.kpis.pendingReviews, 4);
      expect(dashboard.kpis.directConflicts, 2);
      expect(dashboard.distribution, hasLength(3));
      expect(dashboard.pipeline, hasLength(4));
      expect(dashboard.alerts, hasLength(3));
      expect(dashboard.documents, hasLength(3));
    });

    test('a gateway failure yields ViewError', () async {
      final RiskDashboardCubit cubit = RiskDashboardCubit(
        _ThrowingRiskGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<RiskDashboard>>());
    });
  });
}

class _ThrowingRiskGateway implements RiskDashboardGateway {
  @override
  Future<RiskDashboard> load() async => throw Exception('provider down');
}
