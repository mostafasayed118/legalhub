import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_resolution_dashboard_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictResolutionDashboardScreen (W1)', () {
    testWidgets('renders the KPIs, queue, walls and department risk', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Executive dashboard'), findsOneWidget);
      expect(find.text('14'), findsOneWidget);
      expect(find.text('28'), findsOneWidget);
      expect(find.text('3'), findsOneWidget);
      expect(find.text('42'), findsOneWidget);
      expect(
        find.text('Global Tech Acquisition - Project Orion'),
        findsOneWidget,
      );
      expect(
        find.text('Estate of H. Vance - Trust Restructure'),
        findsOneWidget,
      );
      expect(find.text('Barrier: Meridia Health Merger'), findsOneWidget);
      expect(find.text('Litigation'), findsOneWidget);
      expect(find.text('42% (High risk)'), findsOneWidget);
      expect(find.text('2.4 days'), findsOneWidget);
    });

    testWidgets('a server-side action renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Generate report'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('Review opens the queue row sheet', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Review').first);
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
