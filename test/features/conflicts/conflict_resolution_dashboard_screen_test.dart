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

    testWidgets('each pair of KPI cards shares one height', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(360, 2400),
      );

      final Finder rows = find.byType(IntrinsicHeight);
      expect(rows, findsNWidgets(2));
      for (int i = 0; i < 2; i++) {
        final Finder cards = find.descendant(
          of: rows.at(i),
          matching: find.byType(Expanded),
        );
        expect(cards, findsNWidgets(2));
        final Set<double> heights = <double>{
          tester.getSize(cards.at(0)).height,
          tester.getSize(cards.at(1)).height,
        };
        expect(
          heights,
          hasLength(1),
          reason: 'pair $i must share one height, got $heights',
        );
      }
    });

    testWidgets('queue rows pluralise the days-pending label', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(800, 2400),
      );

      expect(find.textContaining('3 days pending'), findsWidgets);
      expect(find.textContaining('1 day pending'), findsWidgets);
      expect(
        find.textContaining('1 days pending'),
        findsNothing,
        reason: 'the singular queue row must not say "1 days pending"',
      );
    });

    testWidgets('a server-side action renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictResolutionDashboardScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('New matter'));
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
