import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/shared_case_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('SharedCaseScreen (W2)', () {
    testWidgets('renders the documents, milestones, team and activity', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const SharedCaseScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Shared case workspace'), findsOneWidget);
      expect(find.text('TechCorp vs. Nexus'), findsOneWidget);
      expect(find.text('Initial_Brief_v4.pdf'), findsOneWidget);
      expect(find.text('Patent_Exhibit_A.zip'), findsOneWidget);
      expect(find.text('Research_Memo_Case_Law.docx'), findsOneWidget);
      expect(find.text('Discovery phase commencement'), findsOneWidget);
      expect(find.text('Pre-trial hearing'), findsOneWidget);
      expect(find.text('Sarah Williams'), findsOneWidget);
      expect(find.text('John Davis'), findsOneWidget);
      expect(find.textContaining('added a new motion'), findsOneWidget);
      expect(find.textContaining('updated the Research Brief'), findsOneWidget);
    });

    testWidgets('New filing renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const SharedCaseScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('New filing'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('View all files renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const SharedCaseScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('View all files'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
