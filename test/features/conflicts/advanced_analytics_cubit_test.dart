import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_advanced_analytics_gateway.dart';
import 'package:legalhub/features/conflicts/domain/advanced_analytics.dart';
import 'package:legalhub/features/conflicts/presentation/advanced_analytics_cubit.dart';

void main() {
  group('AdvancedAnalyticsCubit', () {
    test('load exposes the KPIs, shares and leads', () async {
      final AdvancedAnalyticsCubit cubit = AdvancedAnalyticsCubit(
        FakeAdvancedAnalyticsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<AnalyticsOverview>>());
      final AnalyticsOverview overview =
          (cubit.state.view as ViewSuccess<AnalyticsOverview>).data;
      expect(overview.resolutionDays, 142);
      expect(overview.realization, '94.8%');
      expect(overview.activeMatters, 1204);
      expect(overview.activeAreas, 84);
      expect(overview.practiceShares, hasLength(4));
      expect(overview.leads, hasLength(3));
      expect(overview.revenueFor(cubit.state.period).growth, r'$4.82M');
    });

    test('the period switch swaps the revenue figures', () async {
      final AdvancedAnalyticsCubit cubit = AdvancedAnalyticsCubit(
        FakeAdvancedAnalyticsGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setPeriod(AnalyticsPeriod.quarterly);

      expect(cubit.state.period, AnalyticsPeriod.quarterly);
      final AnalyticsOverview overview =
          (cubit.state.view as ViewSuccess<AnalyticsOverview>).data;
      expect(overview.revenueFor(cubit.state.period).growth, r'$1.46M');
      expect(overview.revenueFor(cubit.state.period).invoiced, r'$0.98M');
    });

    test('a gateway failure yields ViewError', () async {
      final AdvancedAnalyticsCubit cubit = AdvancedAnalyticsCubit(
        _ThrowingAnalyticsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<AnalyticsOverview>>());
    });
  });
}

class _ThrowingAnalyticsGateway implements AdvancedAnalyticsGateway {
  @override
  Future<AnalyticsOverview> load() async => throw Exception('provider down');
}
