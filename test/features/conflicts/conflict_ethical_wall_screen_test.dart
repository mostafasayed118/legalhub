import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_ethical_wall_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictEthicalWallScreen (W1)', () {
    testWidgets('renders the matter, scope, protocols and workflow', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Configure information barrier'), findsOneWidget);
      expect(find.text('MTR-9921-ALPHA'), findsOneWidget);
      expect(
        find.textContaining('Standard Chartered FinTech Group'),
        findsOneWidget,
      );
      expect(find.text('Blocked practice areas'), findsOneWidget);
      expect(find.text('Jonathan Thorne'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Restrict document access'), findsOneWidget);
      expect(find.text('Physical office separation'), findsOneWidget);
      expect(find.text('Workflow status'), findsOneWidget);
      expect(find.textContaining('Valid & audit-ready'), findsOneWidget);
    });

    testWidgets('a practice area chip toggles', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      FilterChip tax = tester.widget<FilterChip>(
        find.widgetWithText(FilterChip, 'Taxation'),
      );
      expect(tax.selected, isFalse);

      await tester.tap(find.widgetWithText(FilterChip, 'Taxation'));
      await tester.pumpAndSettle();

      tax = tester.widget<FilterChip>(
        find.widgetWithText(FilterChip, 'Taxation'),
      );
      expect(tax.selected, isTrue);
    });

    testWidgets('Block flips to Blocked', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Block').first);
      await tester.pumpAndSettle();

      expect(find.text('Blocked'), findsOneWidget);
    });

    testWidgets('save draft renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Save draft'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('deploy asks for confirmation first', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Acknowledge & deploy'));
      await tester.pumpAndSettle();

      expect(find.text('Deploy ethical wall?'), findsOneWidget);
      expect(find.text('Configure information barrier'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Cancel'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Deploy ethical wall?'), findsNothing);
      expect(find.text('Configure information barrier'), findsOneWidget);
    });
  });
}
