import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_ethical_wall_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictEthicalWallScreen (W1)', () {
    testWidgets('renders the matter, scope, protocols and workflow', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      expect(find.text('Configure information barrier'), findsOneWidget);
      expect(find.text('MTR-9921-ALPHA'), findsOneWidget);
      expect(
        find.textContaining('Standard Chartered FinTech Group'),
        findsOneWidget,
      );
      expect(find.text('Blocked practice areas'), findsOneWidget);
      expect(find.text('Jonathan Thorne'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Restrict document access'), findsOneWidget);
      expect(find.text('Physical office separation'), findsOneWidget);
      expect(find.text('Workflow status'), findsOneWidget);
      expect(find.textContaining('Valid & audit-ready'), findsOneWidget);
    });

    testWidgets('a practice area chip toggles', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      FilterChip tax = tester.widget<FilterChip>(
        find.widgetWithText(FilterChip, 'Taxation'),
      );
      expect(tax.selected, isFalse);

      await tester.tap(find.widgetWithText(FilterChip, 'Taxation'));
      await tester.pumpAndSettle();

      tax = tester.widget<FilterChip>(
        find.widgetWithText(FilterChip, 'Taxation'),
      );
      expect(tax.selected, isTrue);
    });

    testWidgets('Block flips to Blocked', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Block').first);
      await tester.pumpAndSettle();

      expect(find.text('Blocked'), findsOneWidget);
    });

    testWidgets('save draft renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Save draft'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('deploy asks for confirmation first', (tester) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(800, 2400),
      );

      await tester.tap(find.text('Acknowledge & deploy'));
      await tester.pumpAndSettle();

      expect(find.text('Deploy ethical wall?'), findsOneWidget);
      expect(find.text('Configure information barrier'), findsOneWidget);

      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Cancel'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Deploy ethical wall?'), findsNothing);
      expect(find.text('Configure information barrier'), findsOneWidget);
    });

    testWidgets('the scope header survives 320dp at text scale 2.0', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(320, 2400),
        textScale: 2.0,
      );

      expect(find.text('Define barrier scope'), findsOneWidget);
      expect(find.text('Administrative override req.'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('confirming the deploy pops back with the deployed note', (
      tester,
    ) async {
      final GoRouter router = GoRouter(
        routes: <RouteBase>[
          GoRoute(
            path: '/',
            builder: (BuildContext context, GoRouterState state) => Scaffold(
              body: Center(
                child: Builder(
                  builder: (BuildContext context) => TextButton(
                    onPressed: () => context.push('/wall'),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/wall',
            builder: (BuildContext context, GoRouterState state) =>
                const ConflictEthicalWallScreen(),
          ),
        ],
      );
      addTearDown(router.dispose);
      tester.view.physicalSize = const Size(800, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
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
      await tester.tap(find.text('Acknowledge & deploy'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.text('Deploy'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Ethical wall deployed (demo).'), findsOneWidget);
      expect(find.text('Configure information barrier'), findsNothing);
    });

    testWidgets('body person rows render with the app theme', (tester) async {
      tester.view.physicalSize = const Size(360, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          theme: LegalHubTheme.light,
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ConflictEthicalWallScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Step 04: Ethical wall deployment'), findsOneWidget);
      expect(find.text('Jonathan Thorne'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Block'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
    });
  });
}
