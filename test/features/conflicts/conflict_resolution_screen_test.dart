import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_resolution_overview_screen.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictResolutionOverviewScreen (W1)', () {
    testWidgets('renders the KPIs, queue and history', (tester) async {
      await pumpApp(tester, home: const ConflictResolutionOverviewScreen());

      expect(find.text('Conflict Resolution Overview'), findsOneWidget);
      expect(find.text('08'), findsOneWidget);
      expect(find.text('14'), findsOneWidget);
      expect(find.text('29'), findsOneWidget);
      expect(find.text('Project Vulcan x Zenith Group'), findsOneWidget);
      expect(find.text('Aria Biotics M&A Due Diligence'), findsOneWidget);
      expect(find.text('Lexington Real Estate Trust'), findsOneWidget);
      expect(find.text('Global Tech Acquisitions'), findsOneWidget);
      expect(find.text('Project Silverfin'), findsOneWidget);
      expect(find.text('Matter #8821-B'), findsOneWidget);
    });

    testWidgets('a server-side action renders the demo note', (tester) async {
      await pumpApp(tester, home: const ConflictResolutionOverviewScreen());

      await tester.tap(find.text('Assign investigator'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('Details opens the queue row sheet', (tester) async {
      await pumpApp(tester, home: const ConflictResolutionOverviewScreen());

      await tester.tap(find.text('Details').first);
      await tester.pumpAndSettle();

      expect(
        find.text('Potential Adverse Interest in Chapter 11 Proceedings'),
        findsNWidgets(2),
      );
      expect(find.text('Marcus Thorne, Senior Counsel'), findsNWidgets(2));
    });
  });
}
