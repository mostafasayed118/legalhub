import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/filing_workspace_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('FilingWorkspaceScreen (W3)', () {
    testWidgets('renders the filing, the attachments and the checklist', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const FilingWorkspaceScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Filing submission'), findsOneWidget);
      expect(find.text('FIL-9921'), findsOneWidget);
      expect(find.text('Draft'), findsOneWidget);
      expect(
        find.text('Target agency: Securities and Exchange Commission (SEC)'),
        findsOneWidget,
      );
      expect(find.text('Required attachments'), findsOneWidget);
      expect(find.text('3 of 4 uploaded'), findsOneWidget);
      expect(find.text('Form 10-K Summary'), findsOneWidget);
      expect(find.text('Audited Financial Statements'), findsOneWidget);
      expect(find.text('Affidavit of Compliance'), findsOneWidget);
      expect(find.text('Legal Opinion Letter'), findsOneWidget);
      expect(find.text('Submission checklist'), findsOneWidget);
      expect(find.text('Document upload'), findsOneWidget);
      expect(find.text('Validation check'), findsOneWidget);
      expect(find.text('Legal sign-off'), findsOneWidget);
      expect(find.text('Transmission'), findsOneWidget);
      expect(find.text('Filing health'), findsOneWidget);
      expect(find.text('94%'), findsOneWidget);
    });

    testWidgets('Submit for review renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const FilingWorkspaceScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Submit for review'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('Save draft renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const FilingWorkspaceScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Save draft'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
