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

  // The default pumpApp theme does not reproduce the device failures:
  // the app theme sets button minimumSize widths and the title style.
  Future<void> pumpWithAppTheme(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: LegalHubTheme.forBrightness(Brightness.light),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const ConflictEthicalWallScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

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

    testWidgets('title wraps instead of truncating at phone width', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const ConflictEthicalWallScreen(),
        size: const Size(360, 852),
      );

      final Text title = tester.widget<Text>(
        find.text('Configure information barrier'),
      );
      expect(title.maxLines, 2);
      expect(title.overflow, TextOverflow.visible);
      // The body is static localized content (this screen has no data
      // source); pin that it renders at phone width.
      expect(find.text('Step 04: Ethical wall deployment'), findsOneWidget);
      expect(find.textContaining('formal ethical wall'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('title wraps inside the taller toolbar with the app theme', (
      tester,
    ) async {
      await pumpWithAppTheme(tester, const Size(360, 852));

      final Finder title = find.text('Configure information barrier');
      final AppBar appBar = tester.widget<AppBar>(find.byType(AppBar));
      expect(appBar.toolbarHeight, 72);
      final Text titleWidget = tester.widget<Text>(title);
      expect(titleWidget.softWrap, isTrue);
      final RichText richText = tester.widget<RichText>(
        find.descendant(of: title, matching: find.byType(RichText)),
      );
      expect(richText.softWrap, isTrue);
      // Two wrapped lines must fit vertically inside the toolbar.
      expect(tester.getSize(title).height, greaterThan(28));
      expect(
        tester.getBottomRight(title).dy,
        lessThanOrEqualTo(tester.getBottomRight(find.byType(AppBar)).dy),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('body person rows render with the app theme', (tester) async {
      await pumpWithAppTheme(tester, const Size(360, 2400));

      expect(find.text('Step 04: Ethical wall deployment'), findsOneWidget);
      expect(find.text('MTR-9921-ALPHA'), findsOneWidget);
      expect(find.text('Jonathan Thorne'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Block'), findsNWidgets(2));
      expect(tester.takeException(), isNull);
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
  });
}
