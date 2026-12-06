import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/legal_draft_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('LegalDraftScreen (W2)', () {
    testWidgets('renders the filing and the suggestions', (tester) async {
      await pumpApp(
        tester,
        home: const LegalDraftScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Draft workspace'), findsOneWidget);
      expect(find.text('Opposition Brief'), findsOneWidget);
      expect(find.text('Drafting summary of facts'), findsOneWidget);
      expect(find.textContaining('4:23-CV-0892-LHK'), findsOneWidget);
      expect(
        find.text("DEFENDANT'S OPPOSITION TO MOTION FOR SUMMARY JUDGMENT"),
        findsOneWidget,
      );
      expect(
        find.text('Universal Data Corp. v. Sec. Tech, Inc.'),
        findsOneWidget,
      );
      expect(find.text('Smith v. Regulatory Bd.'), findsOneWidget);
      expect(find.text('Word count: 142 words'), findsOneWidget);
      expect(find.text('Synced to cloud'), findsOneWidget);
    });

    testWidgets('Save draft renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const LegalDraftScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.text('Save draft'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('adding a suggested citation renders the demo note', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const LegalDraftScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.byIcon(Icons.add_circle_outline).first);
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('the filing labels are localized, not hardcoded English', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const LegalDraftScreen(),
        locale: const Locale('ar'),
        size: const Size(800, 2600),
      );

      // The plaintiff/defendant captions, the versus marker and the case
      // number template all come from l10n (the completeness-audit finding).
      expect(find.text('المدعي،'), findsOneWidget);
      expect(find.text('ضد'), findsOneWidget);
      expect(find.text('المدعى عليه.'), findsOneWidget);
      expect(find.text('رقم القضية 4:23-CV-0892-LHK'), findsOneWidget);
      expect(find.text('Plaintiff,'), findsNothing);
      expect(find.text('Defendant.'), findsNothing);
    });
  });
}
