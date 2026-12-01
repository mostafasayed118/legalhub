import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/citation_manager_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('CitationManagerScreen (W2)', () {
    testWidgets('renders the matter, groups and citations', (tester) async {
      await pumpApp(
        tester,
        home: const CitationManagerScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Citation manager'), findsOneWidget);
      expect(find.text('Project Mercury'), findsOneWidget);
      expect(find.text('Supreme Court'), findsWidgets);
      expect(find.text('Appellate'), findsWidgets);
      expect(find.text('District'), findsWidgets);
      expect(
        find.text(
          'Chevron U.S.A., Inc. v. Natural Resources Defense '
          'Council, Inc.',
        ),
        findsOneWidget,
      );
      expect(find.text('Auer v. Robbins'), findsOneWidget);
      expect(find.text('Marbury v. Madison'), findsOneWidget);
      expect(find.text('Loper Bright Enterprises v. Raimondo'), findsOneWidget);
      expect(find.text('Kisor v. Wilkie'), findsOneWidget);
      expect(find.text("Relentless, Inc. v. Dep't of Com."), findsOneWidget);
    });

    testWidgets('the authority filter narrows the groups', (tester) async {
      await pumpApp(
        tester,
        home: const CitationManagerScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.widgetWithText(FilterChip, 'Appellate'));
      await tester.pumpAndSettle();

      expect(find.text('Loper Bright Enterprises v. Raimondo'), findsOneWidget);
      expect(find.text('Kisor v. Wilkie'), findsOneWidget);
      expect(find.text('Auer v. Robbins'), findsNothing);
      expect(find.text('Marbury v. Madison'), findsNothing);
    });

    testWidgets('Export table renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const CitationManagerScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Export table'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
