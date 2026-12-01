import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_analytics_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_analytics.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_analytics_cubit.dart';

void main() {
  group('ConflictAnalyticsCubit', () {
    test('load exposes the KPIs, shares and flagged entities', () async {
      final ConflictAnalyticsCubit cubit = ConflictAnalyticsCubit(
        FakeConflictAnalyticsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<ConflictAnalytics>>());
      final ConflictAnalytics analytics =
          (cubit.state.view as ViewSuccess<ConflictAnalytics>).data;
      expect(analytics.kpis.criticalConflicts, 12);
      expect(analytics.kpis.pendingClearance, 48);
      expect(analytics.kpis.clearedMatters, 342);
      expect(analytics.shares, hasLength(4));
      expect(analytics.flagged, hasLength(3));
    });

    test('a gateway failure yields ViewError', () async {
      final ConflictAnalyticsCubit cubit = ConflictAnalyticsCubit(
        _ThrowingAnalyticsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<ConflictAnalytics>>());
    });
  });
}

class _ThrowingAnalyticsGateway implements ConflictAnalyticsGateway {
  @override
  Future<ConflictAnalytics> load() async => throw Exception('provider down');
}
