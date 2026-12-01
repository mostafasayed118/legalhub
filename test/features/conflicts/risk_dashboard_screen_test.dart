import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/risk_dashboard_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('RiskDashboardScreen (W1)', () {
    testWidgets('renders the KPIs, distribution, pipeline and alerts', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const RiskDashboardScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Risk dashboard'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('04'), findsOneWidget);
      expect(find.text('02'), findsOneWidget);
      expect(find.text('Immediate action required'), findsOneWidget);
      expect(find.text('Corporate M&A'), findsOneWidget);
      expect(find.text('42% volatility'), findsOneWidget);
      expect(find.text('Global Litigation'), findsOneWidget);
      expect(find.text('64% volatility'), findsOneWidget);
      expect(find.text('Drafting'), findsOneWidget);
      expect(find.text('Legal review'), findsOneWidget);
      expect(find.text('Signature'), findsOneWidget);
      expect(find.text('Filed'), findsOneWidget);
      expect(find.text('Vanguard Tech vs. Meridian Corp'), findsOneWidget);
      expect(find.text('Global Logistics Merger'), findsOneWidget);
      expect(find.text('Monthly Audit Trail Exported'), findsOneWidget);
      expect(find.text('Conflict_Waiver_Merger_Final.pdf'), findsOneWidget);
    });

    testWidgets('Generate report renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const RiskDashboardScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.text('Generate report'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('a document download renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const RiskDashboardScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.byIcon(Icons.download_outlined).first);
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
