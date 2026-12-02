import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/active_org_store.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/compliance/presentation/compliance_alerts_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

const String _checkStub = 'conflict-check-stub';
const String _discloseStub = 'conflict-disclose-stub';

void main() {
  tearDown(resetServiceLocator);

  group('compliance alerts conflicts entries', () {
    testWidgets('the search action keeps /alerts below the conflict check', (
      tester,
    ) async {
      final GoRouter router = await _pumpAlertsRoute(tester);

      await tester.tap(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.byIcon(Icons.search),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(_checkStub), findsOneWidget);
      expect(
        router.canPop(),
        isTrue,
        reason:
            'back from the conflict check must return to /alerts; with '
            'context.go the alerts page is replaced and back leaves the app',
      );

      router.pop();
      await tester.pumpAndSettle();
      expect(find.text(_checkStub), findsNothing);
      expect(find.text('Compliance alerts'), findsOneWidget);
    });

    testWidgets('the disclosure action keeps /alerts below the wizard', (
      tester,
    ) async {
      final GoRouter router = await _pumpAlertsRoute(tester);

      await tester.tap(
        find.descendant(
          of: find.byType(AppBar),
          matching: find.byIcon(Icons.gavel_outlined),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(_discloseStub), findsOneWidget);
      expect(
        router.canPop(),
        isTrue,
        reason:
            'back from the disclosure wizard must return to /alerts; with '
            'context.go the alerts page is replaced and back leaves the app',
      );

      router.pop();
      await tester.pumpAndSettle();
      expect(find.text(_discloseStub), findsNothing);
      expect(find.text('Compliance alerts'), findsOneWidget);
    });
  });
}

Future<GoRouter> _pumpAlertsRoute(WidgetTester tester) async {
  await resetServiceLocator();
  configureDependencies();
  serviceLocator<ActiveOrgStore>().select('org-1');

  final GoRouter router = GoRouter(
    initialLocation: AppRoutes.alerts,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.alerts,
        builder: (BuildContext context, GoRouterState state) =>
            const ComplianceAlertsScreen(),
      ),
      GoRoute(
        path: AppRoutes.conflictsCheck,
        builder: (BuildContext context, GoRouterState state) =>
            const Scaffold(body: Text(_checkStub)),
      ),
      GoRoute(
        path: AppRoutes.conflictsDisclose,
        builder: (BuildContext context, GoRouterState state) =>
            const Scaffold(body: Text(_discloseStub)),
      ),
    ],
  );
  addTearDown(router.dispose);

  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );
  await tester.pumpAndSettle();
  return router;
}
