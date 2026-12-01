import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_executive_summary_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_executive_summary.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_executive_summary_cubit.dart';

void main() {
  group('ConflictExecutiveSummaryCubit', () {
    test('load exposes the KPIs, area scores and density', () async {
      final ConflictExecutiveSummaryCubit cubit = ConflictExecutiveSummaryCubit(
        FakeConflictExecutiveSummaryGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<ConflictExecutiveSummary>>());
      final ConflictExecutiveSummary summary =
          (cubit.state.view as ViewSuccess<ConflictExecutiveSummary>).data;
      expect(summary.kpis.totalChecked, 12450);
      expect(summary.kpis.checkedDeltaPercent, 4.2);
      expect(summary.kpis.averageRiskScore, 42);
      expect(summary.kpis.waiverApprovalRate, 87.5);
      expect(summary.kpis.waiverDeltaPercent, 1.1);
      expect(summary.areas, hasLength(4));
      expect(summary.density, hasLength(2));
    });

    test('a gateway failure yields ViewError', () async {
      final ConflictExecutiveSummaryCubit cubit = ConflictExecutiveSummaryCubit(
        _ThrowingSummaryGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<ConflictExecutiveSummary>>());
    });
  });
}

class _ThrowingSummaryGateway implements ConflictExecutiveSummaryGateway {
  @override
  Future<ConflictExecutiveSummary> load() async =>
      throw Exception('provider down');
}
