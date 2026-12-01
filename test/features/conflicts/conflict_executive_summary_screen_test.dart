import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_executive_summary_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictExecutiveSummaryScreen (W1)', () {
    testWidgets('renders the KPIs, area scores and density', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictExecutiveSummaryScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Executive summary'), findsOneWidget);
      expect(find.text('Q3 2023 overview'), findsOneWidget);
      expect(find.text('12,450'), findsOneWidget);
      expect(find.text('+4.2%'), findsOneWidget);
      expect(find.text('42 / 100'), findsOneWidget);
      expect(find.text('87.5%'), findsOneWidget);
      expect(find.text('-1.1%'), findsOneWidget);
      expect(find.text('High risk (78)'), findsOneWidget);
      expect(find.text('Elevated (64)'), findsOneWidget);
      expect(find.text('Moderate (42)'), findsOneWidget);
      expect(find.text('Low (21)'), findsOneWidget);
      expect(find.text('US'), findsOneWidget);
      expect(find.text('450'), findsOneWidget);
      expect(find.text('EU'), findsOneWidget);
      expect(find.text('890'), findsOneWidget);
    });

    testWidgets('View full briefing renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictExecutiveSummaryScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('View full briefing'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('Export PDF renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictExecutiveSummaryScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Export PDF'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
