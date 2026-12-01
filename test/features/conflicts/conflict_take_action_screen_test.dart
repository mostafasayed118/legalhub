import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_take_action_screen.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_request_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictTakeActionScreen (W1)', () {
    testWidgets('renders the four procedures with estimates', (tester) async {
      await pumpApp(tester, home: const ConflictTakeActionScreen());

      expect(find.text('Action required'), findsOneWidget);
      expect(find.text('Initiate ethical wall'), findsOneWidget);
      expect(find.text('Request waiver'), findsOneWidget);
      expect(find.text('Escalate to partner'), findsOneWidget);
      expect(find.text('File regulatory disclosure'), findsOneWidget);
      expect(find.text('Est. 24-48h'), findsOneWidget);
      expect(find.text('Est. 3-5 days'), findsOneWidget);
      expect(find.text('Est. 12-24h'), findsOneWidget);
      expect(find.text('Est. 7-14 days'), findsOneWidget);
    });

    testWidgets('a server-side procedure renders the demo note', (
      tester,
    ) async {
      await pumpApp(tester, home: const ConflictTakeActionScreen());

      await tester.tap(
        find.widgetWithText(TextButton, 'Select procedure').at(2),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this procedure lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('request waiver opens the request form', (tester) async {
      await pumpWithRouter(tester);

      await tester.tap(
        find.widgetWithText(TextButton, 'Select procedure').at(1),
      );
      await tester.pumpAndSettle();

      expect(find.text('Request Conflict Waiver'), findsOneWidget);
    });

    testWidgets('cancel pops back', (tester) async {
      await pumpWithRouter(tester);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('open'), findsOneWidget);
    });
  });
}

Future<void> pumpWithRouter(WidgetTester tester) async {
  await resetServiceLocator();
  configureDependencies();
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final GoRouter router = GoRouter(
    initialLocation: '/actions',
    routes: <RouteBase>[
      GoRoute(
        path: '/actions',
        builder: (BuildContext context, GoRouterState state) => Scaffold(
          body: Center(
            child: Builder(
              builder: (BuildContext inner) => TextButton(
                onPressed: () => inner.push('/conflicts/take-action'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/conflicts/take-action',
        builder: (BuildContext context, GoRouterState state) =>
            const ConflictTakeActionScreen(),
      ),
      GoRoute(
        path: '/conflicts/waivers/new',
        builder: (BuildContext context, GoRouterState state) =>
            const ConflictWaiverRequestScreen(),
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
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}
