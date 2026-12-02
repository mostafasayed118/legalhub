import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/compliance_audit_trail_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ComplianceAuditTrailScreen (W5)', () {
    testWidgets('renders the counters, the log and the notice', (tester) async {
      await pumpApp(
        tester,
        home: const ComplianceAuditTrailScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Compliance audit trail'), findsOneWidget);
      expect(find.text('1,284'), findsOneWidget);
      expect(find.text('42'), findsOneWidget);
      expect(find.text('03'), findsOneWidget);
      expect(find.text('01'), findsOneWidget);
      expect(find.text('Signed Waiver Approval Protocol'), findsOneWidget);
      expect(
        find.text('Conflict Flag Triggered: Adverse Entity Match'),
        findsOneWidget,
      );
      expect(
        find.text('Manual System Override: Ethical Wall Certified'),
        findsOneWidget,
      );
      expect(find.text('Showing 4 of 1284 entries'), findsOneWidget);
      expect(find.text('Integrity spotlight'), findsOneWidget);
      expect(find.text('ISO 27001'), findsOneWidget);
    });

    testWidgets('the Flagged filter keeps the adverse-match entry only', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ComplianceAuditTrailScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.widgetWithText(FilterChip, 'Flagged'));
      await tester.pumpAndSettle();

      expect(
        find.text('Conflict Flag Triggered: Adverse Entity Match'),
        findsOneWidget,
      );
      expect(find.text('Signed Waiver Approval Protocol'), findsNothing);
      expect(
        find.text('Manual System Override: Ethical Wall Certified'),
        findsNothing,
      );
    });

    testWidgets('the details action opens the entry sheet', (tester) async {
      await pumpApp(
        tester,
        home: const ComplianceAuditTrailScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.byIcon(Icons.open_in_new).first);
      await tester.pumpAndSettle();

      expect(
        find.text('This entry is immutable and cannot be edited.'),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text('Matter: M-2023-9941'),
        ),
        findsOneWidget,
      );
      expect(find.text('Matter: M-2023-9941'), findsNWidgets(3));
    });
  });
}
