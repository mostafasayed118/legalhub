import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/ethical_wall_audit_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('EthicalWallAuditScreen (W1)', () {
    testWidgets('renders the integrity, barriers, feed and screened list', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const EthicalWallAuditScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Ethical wall audit'), findsOneWidget);
      expect(find.text('98%'), findsOneWidget);
      expect(find.text('Compliant'), findsOneWidget);
      expect(find.text('Project Titan Merger'), findsOneWidget);
      expect(find.text('Apex vs. Horizon Tech'), findsOneWidget);
      expect(find.text('Global Logistics Restructuring'), findsOneWidget);
      expect(find.text('Estate of J.R. Sterling'), findsOneWidget);
      expect(find.text('System scan completed'), findsOneWidget);
      expect(find.text('Access request flagged'), findsOneWidget);
      expect(find.text('Personnel onboarded to wall'), findsOneWidget);
      expect(find.text('Eleanor Vance'), findsOneWidget);
      expect(find.text('Marcus Thorne'), findsOneWidget);
    });

    testWidgets('Export report renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const EthicalWallAuditScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Export report'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('View full registry renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const EthicalWallAuditScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('View full registry'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
