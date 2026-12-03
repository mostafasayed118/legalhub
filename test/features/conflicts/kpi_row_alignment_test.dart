import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/advanced_analytics_screen.dart';
import 'package:legalhub/features/conflicts/presentation/case_management_dashboard_screen.dart';
import 'package:legalhub/features/conflicts/presentation/regulatory_filings_screen.dart';
import 'package:legalhub/features/conflicts/presentation/risk_dashboard_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

/// The KPI rows in these dashboards used to centre-align their cards, so three
/// cards with different content heights had staggered tops and bottoms on a
/// phone (device review 2026-12-03). Each row is now `IntrinsicHeight` +
/// `CrossAxisAlignment.stretch`, which these tests pin: the three slots in the
/// row must all report the same height.
void main() {
  tearDown(resetServiceLocator);

  testWidgets(
    'risk dashboard: the KPI cards in one row share a height',
    (tester) => expectKpiRowAligned(
      tester,
      'risk dashboard',
      const RiskDashboardScreen(),
    ),
  );

  testWidgets(
    'regulatory filings: the KPI cards in one row share a height',
    (tester) => expectKpiRowAligned(
      tester,
      'regulatory filings',
      const RegulatoryFilingsScreen(),
    ),
  );

  testWidgets(
    'advanced analytics: the KPI cards in one row share a height',
    (tester) => expectKpiRowAligned(
      tester,
      'advanced analytics',
      const AdvancedAnalyticsScreen(),
    ),
  );

  testWidgets(
    'case management: the KPI cards in one row share a height',
    (tester) => expectKpiRowAligned(
      tester,
      'case management',
      const CaseManagementDashboardScreen(),
    ),
  );
}

Future<void> expectKpiRowAligned(
  WidgetTester tester,
  String name,
  Widget screen,
) async {
  await pumpApp(tester, home: screen, size: const Size(360, 2400));

  final Finder row = find
      .descendant(
        of: find.byType(IntrinsicHeight).first,
        matching: find.byType(Row),
      )
      .first;
  expect(
    tester.widget<Row>(row).crossAxisAlignment,
    CrossAxisAlignment.stretch,
    reason: '$name must stretch its KPI cards to one height',
  );

  final Finder cards = find.descendant(
    of: find.byType(IntrinsicHeight).first,
    matching: find.byType(Expanded),
  );
  expect(cards, findsNWidgets(3));

  final Set<double> heights = <double>{
    for (int i = 0; i < 3; i++) tester.getSize(cards.at(i)).height,
  };
  expect(
    heights,
    hasLength(1),
    reason: '$name cards must share one height, got $heights',
  );
}
