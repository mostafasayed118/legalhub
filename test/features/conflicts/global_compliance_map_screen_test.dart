import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/global_compliance_map_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('GlobalComplianceMapScreen (W3)', () {
    testWidgets('renders the jurisdiction and the global matters', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const GlobalComplianceMapScreen(),
        size: const Size(800, 2000),
      );

      expect(find.text('Global compliance map'), findsOneWidget);
      expect(find.text('Elevated'), findsWidgets);
      expect(find.text('United Kingdom'), findsOneWidget);
      expect(find.text('Regulator: FCA / PRA'), findsOneWidget);
      expect(find.text('Primary statute: FSMA 2023'), findsOneWidget);
      expect(find.text('Project Orion'), findsOneWidget);
      expect(find.text('Fintech Alpha'), findsOneWidget);
      expect(find.text('Action required'), findsOneWidget);
      expect(find.text('In review'), findsOneWidget);
    });

    testWidgets('Export global risk report renders the demo note', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const GlobalComplianceMapScreen(),
        size: const Size(800, 2000),
      );

      await tester.tap(find.text('Export global risk report'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('View all renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const GlobalComplianceMapScreen(),
        size: const Size(800, 2000),
      );

      await tester.tap(find.text('View all'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
