import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_analytics_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictAnalyticsScreen (W1)', () {
    testWidgets('renders the KPIs, practice shares and flagged entities', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictAnalyticsScreen(),
        size: const Size(800, 2200),
      );

      expect(find.text('Conflict analytics'), findsOneWidget);
      expect(find.text('Q3 conflict clearance overview'), findsOneWidget);
      expect(find.text('12'), findsOneWidget);
      expect(find.text('48'), findsOneWidget);
      expect(find.text('342'), findsOneWidget);
      expect(find.text('45%'), findsOneWidget);
      expect(find.text('25%'), findsOneWidget);
      expect(find.text('20%'), findsOneWidget);
      expect(find.text('10%'), findsOneWidget);
      expect(find.text('AeroDynamics Global Corp.'), findsOneWidget);
      expect(find.text('TechNova Solutions Ltd.'), findsOneWidget);
      expect(find.text('Meridian Holdings'), findsOneWidget);
    });

    testWidgets('View map renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictAnalyticsScreen(),
        size: const Size(800, 2200),
      );

      await tester.tap(find.text('View map'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('Details opens the entity sheet', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictAnalyticsScreen(),
        size: const Size(800, 2200),
      );

      await tester.tap(find.text('Details').first);
      await tester.pumpAndSettle();

      expect(find.text('AeroDynamics Global Corp.'), findsNWidgets(2));
      expect(find.text('S. Reynolds (M&A)'), findsNWidgets(2));
    });
  });
}
