import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/advanced_analytics_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('AdvancedAnalyticsScreen (W4)', () {
    testWidgets('renders the KPIs, distribution and leads', (tester) async {
      await pumpApp(
        tester,
        home: const AdvancedAnalyticsScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Advanced analytics'), findsOneWidget);
      expect(find.text('142 days'), findsOneWidget);
      expect(find.text('94.8%'), findsOneWidget);
      expect(find.text('1,204'), findsOneWidget);
      expect(find.text(r'$4.82M'), findsOneWidget);
      expect(find.text('Corporate law'), findsOneWidget);
      expect(find.text('42%'), findsOneWidget);
      expect(find.text('Alexander Sterling'), findsOneWidget);
      expect(find.text('9.8'), findsOneWidget);
      expect(find.text('Julian Thorne'), findsOneWidget);
    });

    testWidgets('the period switch swaps the revenue card', (tester) async {
      await pumpApp(
        tester,
        home: const AdvancedAnalyticsScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Quarterly'));
      await tester.pumpAndSettle();

      expect(find.text('Quarterly revenue growth'), findsOneWidget);
      expect(find.text(r'$1.46M'), findsOneWidget);
      expect(find.text(r'$4.82M'), findsNothing);
    });

    testWidgets('Download financial statement renders the demo note', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const AdvancedAnalyticsScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Download financial statement'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
