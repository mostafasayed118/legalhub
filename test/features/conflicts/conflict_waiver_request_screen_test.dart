import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_request_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictWaiverRequestScreen (W1)', () {
    testWidgets('renders the detected-conflict context', (tester) async {
      await pumpRequest(tester);

      expect(find.text('Request Conflict Waiver'), findsOneWidget);
      expect(find.text('Vanguard Logistics Corp'), findsOneWidget);
      expect(find.text('VLC-2024-EXP-08'), findsOneWidget);
      expect(find.text('Eleanor Thorne'), findsOneWidget);
      expect(find.text('Conflict detected'), findsOneWidget);
    });

    testWidgets('a short justification blocks the submit', (tester) async {
      await pumpRequest(tester);

      await tester.tap(find.text('Submit for approval'));
      await tester.pumpAndSettle();

      expect(
        find.text('Please provide at least 50 characters.'),
        findsOneWidget,
      );
      expect(find.text('Request Conflict Waiver'), findsOneWidget);
      final List<ConflictWaiver> rows =
          await serviceLocator<ConflictWaiverGateway>().list();
      expect(rows, hasLength(5));
    });

    testWidgets('a valid submit appends the waiver and pops back', (
      tester,
    ) async {
      await pumpRequest(tester);

      await tester.enterText(
        find.byType(TextField),
        'A detailed justification for the waiver request that is long enough.',
      );
      await tester.tap(find.text('Submit for approval'));
      await tester.pumpAndSettle();

      expect(find.text('open'), findsOneWidget);
      final List<ConflictWaiver> rows =
          await serviceLocator<ConflictWaiverGateway>().list();
      expect(rows, hasLength(6));
      expect(rows.first.entityName, 'Vanguard Logistics Corp');
    });
  });
}

Future<void> pumpRequest(WidgetTester tester) async {
  await resetServiceLocator();
  configureDependencies();
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final GoRouter router = GoRouter(
    initialLocation: '/waivers',
    routes: <RouteBase>[
      GoRoute(
        path: '/waivers',
        builder: (BuildContext context, GoRouterState state) => Scaffold(
          body: Center(
            child: Builder(
              builder: (BuildContext inner) => TextButton(
                onPressed: () => inner.push<bool>('/waivers/new'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/waivers/new',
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
