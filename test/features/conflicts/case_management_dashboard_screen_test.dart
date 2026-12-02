import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/case_management_dashboard_screen.dart';
import 'package:legalhub/features/conflicts/presentation/statutory_research_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('CaseManagementDashboardScreen (W5)', () {
    testWidgets('renders the counters, tasks, filings and next hearing', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const CaseManagementDashboardScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Case management'), findsOneWidget);
      expect(find.text('24'), findsOneWidget);
      expect(find.text('07'), findsOneWidget);
      expect(find.text('03'), findsOneWidget);
      expect(
        find.text('Finalize Deposition - Anderson v. State'),
        findsOneWidget,
      );
      expect(find.text('Review Merger Agreement'), findsOneWidget);
      expect(find.text('Urgent'), findsOneWidget);
      expect(find.text('Form 10-K Amendment'), findsOneWidget);
      expect(find.text('Order Granting Continuance'), findsOneWidget);
      expect(find.text('Tomorrow, 9:00 AM'), findsOneWidget);
      expect(
        find.text('Superior Court, Room 402B • Miller v. Harrison'),
        findsOneWidget,
      );
    });

    testWidgets('Go to library opens the research browser', (tester) async {
      await pumpDashboardWithRouter(tester);

      await tester.ensureVisible(find.text('Go to library'));
      await tester.tap(find.text('Go to library'));
      await tester.pumpAndSettle();

      expect(find.text('Research browser'), findsOneWidget);
    });

    testWidgets('Prepare documents renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const CaseManagementDashboardScreen(),
        size: const Size(800, 2600),
      );

      await tester.ensureVisible(find.text('Prepare documents'));
      await tester.tap(find.text('Prepare documents'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}

Future<void> pumpDashboardWithRouter(WidgetTester tester) async {
  await resetServiceLocator();
  configureDependencies();
  tester.view.physicalSize = const Size(800, 2600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final GoRouter router = GoRouter(
    initialLocation: '/cases/dashboard',
    routes: <RouteBase>[
      GoRoute(
        path: '/cases/dashboard',
        builder: (BuildContext context, GoRouterState state) =>
            const CaseManagementDashboardScreen(),
      ),
      GoRoute(
        path: '/research/browser',
        builder: (BuildContext context, GoRouterState state) =>
            const StatutoryResearchScreen(),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  await tester.pumpAndSettle();
}
