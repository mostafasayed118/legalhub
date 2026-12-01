import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_review_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  tearDown(resetServiceLocator);

  group('ConflictWaiverReviewScreen (W1)', () {
    testWidgets('renders the review sections', (tester) async {
      await pumpReview(tester);

      expect(find.text('Waiver review'), findsOneWidget);
      expect(find.text('Vanguard Logistics Corp'), findsWidgets);
      expect(find.text('VLG-8821-NY'), findsOneWidget);
      expect(
        find.text('Global Supply Chain & Freight Forwarding'),
        findsOneWidget,
      );
      expect(find.text('Southern District of New York'), findsOneWidget);
      expect(find.text('Waiver_Affidavit_VLG_V1.pdf'), findsOneWidget);
      expect(
        find.text('BlueWater Shipping v. Global Port Authority'),
        findsOneWidget,
      );
      expect(find.text('Ethical Wall Implementation'), findsOneWidget);
      expect(find.text('Attorney justification & analysis'), findsOneWidget);
      expect(find.text('Compliance Review Initialed'), findsOneWidget);
    });

    testWidgets('approve persists and pops back', (tester) async {
      await pumpReview(tester);

      await tester.tap(find.text('Approve waiver'));
      await tester.pumpAndSettle();

      expect(find.text('open'), findsOneWidget);
      final ConflictWaiver? updated =
          await serviceLocator<ConflictWaiverGateway>().find('waiver-vanguard');
      expect(updated!.status, WaiverStatus.approved);
    });

    testWidgets('request more information moves the row to actionRequired', (
      tester,
    ) async {
      await pumpReview(tester);

      await tester.tap(find.text('Request more information'));
      await tester.pumpAndSettle();

      expect(find.text('open'), findsOneWidget);
      final ConflictWaiver? updated =
          await serviceLocator<ConflictWaiverGateway>().find('waiver-vanguard');
      expect(updated!.status, WaiverStatus.actionRequired);
    });
  });
}

Future<void> pumpReview(WidgetTester tester) async {
  await resetServiceLocator();
  configureDependencies();
  tester.view.physicalSize = const Size(800, 1800);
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
                onPressed: () =>
                    inner.push<bool>('/waivers/waiver-vanguard/review'),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/waivers/:waiverId/review',
        builder: (BuildContext context, GoRouterState state) =>
            ConflictWaiverReviewScreen(
              waiverId: state.pathParameters['waiverId'] ?? '',
            ),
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
