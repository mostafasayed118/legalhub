import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/statutory_research_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('StatutoryResearchScreen (W2)', () {
    testWidgets('renders the results and jurisdiction facets', (tester) async {
      await pumpApp(
        tester,
        home: const StatutoryResearchScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Research browser'), findsOneWidget);
      expect(
        find.text('Refined search for regulatory compliance and case law.'),
        findsOneWidget,
      );
      expect(find.text('Google LLC v. Oracle America, Inc.'), findsOneWidget);
      expect(find.text('Oracle America, Inc. v. Google Inc.'), findsOneWidget);
      expect(
        find.text('Sega Enterprises Ltd. v. Accolade, Inc.'),
        findsOneWidget,
      );
      expect(find.text('Supreme Court'), findsOneWidget);
      expect(find.text('9th Circuit'), findsOneWidget);
      expect(find.text('2nd Circuit'), findsOneWidget);
      expect(find.text('98% match'), findsOneWidget);
    });

    testWidgets('the search field filters the results', (tester) async {
      await pumpApp(
        tester,
        home: const StatutoryResearchScreen(),
        size: const Size(800, 2600),
      );

      await tester.enterText(find.byType(TextField), 'sega');
      await tester.pumpAndSettle();

      expect(
        find.text('Sega Enterprises Ltd. v. Accolade, Inc.'),
        findsOneWidget,
      );
      expect(find.text('Google LLC v. Oracle America, Inc.'), findsNothing);
      expect(find.text('Oracle America, Inc. v. Google Inc.'), findsNothing);
    });

    testWidgets('Export results renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const StatutoryResearchScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.text('Export results'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
