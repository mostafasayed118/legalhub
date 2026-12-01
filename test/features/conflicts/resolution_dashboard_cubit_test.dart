import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_resolution_dashboard_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_dashboard.dart';
import 'package:legalhub/features/conflicts/presentation/resolution_dashboard_cubit.dart';

void main() {
  group('ResolutionDashboardCubit', () {
    test('load exposes the KPIs, queue, walls, risks and velocity', () async {
      final ResolutionDashboardCubit cubit = ResolutionDashboardCubit(
        FakeResolutionDashboardGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<ResolutionDashboard>>());
      final ResolutionDashboard dashboard =
          (cubit.state.view as ViewSuccess<ResolutionDashboard>).data;
      expect(dashboard.kpis.activeConflicts, 14);
      expect(dashboard.kpis.pendingWaivers, 28);
      expect(dashboard.kpis.escalatedMatters, 3);
      expect(dashboard.kpis.clearedToday, 42);
      expect(dashboard.queue, hasLength(2));
      expect(dashboard.walls, hasLength(2));
      expect(dashboard.departments, hasLength(4));
      expect(dashboard.velocity, hasLength(3));
      expect(dashboard.currentAverage, 2.4);
    });

    test('a gateway failure yields ViewError', () async {
      final ResolutionDashboardCubit cubit = ResolutionDashboardCubit(
        _ThrowingDashboardGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<ResolutionDashboard>>());
    });
  });
}

class _ThrowingDashboardGateway implements ResolutionDashboardGateway {
  @override
  Future<ResolutionDashboard> load() async => throw Exception('provider down');
}
