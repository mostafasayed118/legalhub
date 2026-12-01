import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/regulatory_filings_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('RegulatoryFilingsScreen (W3)', () {
    testWidgets('renders the counters and the filing queue', (tester) async {
      await pumpApp(
        tester,
        home: const RegulatoryFilingsScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Regulatory filings'), findsOneWidget);
      expect(find.text('14'), findsOneWidget);
      expect(find.text('03'), findsOneWidget);
      expect(find.text('82'), findsOneWidget);
      expect(find.text('FIL-2024-001 · SEC'), findsOneWidget);
      expect(find.text('Quarterly Form 10-Q Compliance Audit'), findsOneWidget);
      expect(find.text('FIL-2024-023 · FINRA'), findsOneWidget);
      expect(find.text('FIL-2023-994 · AML/KYC'), findsOneWidget);
      expect(find.text('FIL-2024-045 · SEC'), findsOneWidget);
      expect(find.text('FIL-2023-882 · GDPR'), findsOneWidget);
      expect(find.text('Flagged'), findsOneWidget);
      expect(find.text('In progress'), findsNWidgets(2));
      expect(find.text('Submitted'), findsNWidgets(2));
      expect(find.text('Showing 5 of 124 filings'), findsOneWidget);
    });

    testWidgets('the SEC filter narrows the queue', (tester) async {
      await pumpApp(
        tester,
        home: const RegulatoryFilingsScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.widgetWithText(FilterChip, 'SEC'));
      await tester.pumpAndSettle();

      expect(find.text('Showing 2 of 124 filings'), findsOneWidget);
      expect(find.text('FIL-2024-001 · SEC'), findsOneWidget);
      expect(find.text('FIL-2024-045 · SEC'), findsOneWidget);
      expect(find.text('FIL-2024-023 · FINRA'), findsNothing);
    });

    testWidgets('New filing renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const RegulatoryFilingsScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.text('New filing'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
