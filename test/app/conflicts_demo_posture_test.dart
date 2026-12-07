import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/active_org_store.dart';
import 'package:legalhub/app/localization/locale_cubit.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/app/theme/theme_cubit.dart';
import 'package:legalhub/core/backend_posture.dart';
import 'package:legalhub/core/observability/error_reporter.dart';
import 'package:legalhub/data/auth/fake_auth_gateway.dart';
import 'package:legalhub/data/local/in_memory_locale_store.dart';
import 'package:legalhub/data/local/in_memory_theme_mode_store.dart';
import 'package:legalhub/data/orgs/fake_membership_repository.dart';
import 'package:legalhub/data/orgs/fake_organization_gateway.dart';
import 'package:legalhub/features/auth/presentation/auth_cubit.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_check_screen.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_status_screen.dart';
import 'package:legalhub/features/conflicts/presentation/disclosure_wizard_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The 2026-12-07 conflicts decision: the 22 conflict-governance demo screens
/// stay demo-only for now, and a configured (real-backend) build must not
/// enter them — their fake gateways stay registered there, while the single
/// demo note is gated on the local-only posture. Configured builds land on the
/// real check screen instead, and the check screen hides its three demo links.
void main() {
  late FakeAuthGateway gateway;
  late AuthCubit authCubit;
  late LocaleCubit localeCubit;
  late ThemeCubit themeCubit;
  GoRouter? router;

  /// The 22 demo-only routes, the waiver review one in its concrete form.
  List<String> demoPaths() => <String>[
    AppRoutes.conflictsWaivers,
    AppRoutes.conflictsWaiverRequest,
    AppRoutes.conflictWaiverReview('waiver-demo-1'),
    AppRoutes.conflictsResolution,
    AppRoutes.conflictsDashboard,
    AppRoutes.conflictsTakeAction,
    AppRoutes.conflictsEthicalWall,
    AppRoutes.conflictsAnalytics,
    AppRoutes.conflictsSummary,
    AppRoutes.conflictsWallAudit,
    AppRoutes.conflictsRisk,
    AppRoutes.conflictsResearchBrowser,
    AppRoutes.conflictsCitations,
    AppRoutes.conflictsDraft,
    AppRoutes.conflictsSharedCase,
    AppRoutes.conflictsComplianceMap,
    AppRoutes.conflictsFiling,
    AppRoutes.conflictsFilings,
    AppRoutes.conflictsAdvancedAnalytics,
    AppRoutes.conflictsCaseDashboard,
    AppRoutes.conflictsAuditTrail,
    AppRoutes.conflictsPartnerNotifications,
  ];

  Future<void> createSession() async {
    gateway = FakeAuthGateway();
    authCubit = AuthCubit(
      gateway,
      InMemoryErrorReporter(),
      FakeMembershipRepository(),
      FakeOrganizationGateway(),
    );
    localeCubit = LocaleCubit(InMemoryLocaleStore());
    await localeCubit.load();
    themeCubit = ThemeCubit(InMemoryThemeModeStore());
    await themeCubit.load();
    await authCubit.startDemoSession();
    serviceLocator<ActiveOrgStore>().select('org-demo-1');
  }

  setUp(() async {
    // Configured (real-backend) posture, registered before
    // configureDependencies() because that registration is first-wins
    // (service_locator.dart). Everything else stays on the fake seams.
    serviceLocator.registerSingleton<BackendPosture>(
      const BackendPosture(isLocalOnly: false),
    );
    configureDependencies();
    await createSession();
  });

  tearDown(() async {
    router?.dispose();
    router = null;
    await authCubit.close();
    await localeCubit.close();
    await themeCubit.close();
    await gateway.dispose();
    await resetServiceLocator();
  });

  Widget harness() => MultiBlocProvider(
    providers: <BlocProvider<dynamic>>[
      BlocProvider<AuthCubit>.value(value: authCubit),
      BlocProvider<LocaleCubit>.value(value: localeCubit),
      BlocProvider<ThemeCubit>.value(value: themeCubit),
    ],
    child: MaterialApp.router(
      routerConfig: router!,
      theme: ThemeData.light(),
      locale: const Locale('en'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    ),
  );

  Future<void> open(WidgetTester tester, String path) async {
    router?.dispose();
    router = createAppRouter(authCubit, initialLocation: path);
    tester.view.physicalSize = const Size(411, 867);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(harness());
    await tester.pumpAndSettle();
  }

  test('the demo-only set names the 22 conflict routes and nothing else', () {
    final List<String> paths = demoPaths();

    // The constant list holds the 21 literal paths; the review route keeps
    // its path parameter and is matched by isDemoOnlyConflictPath.
    expect(demoOnlyConflictPaths, hasLength(21));
    expect(paths, hasLength(22));
    for (final String path in paths) {
      expect(isDemoOnlyConflictPath(path), isTrue, reason: path);
    }

    for (final String realPath in <String>[
      AppRoutes.conflictsCheck,
      AppRoutes.conflictsDisclose,
      AppRoutes.research,
      AppRoutes.tasks,
      AppRoutes.home,
      AppRoutes.settings,
    ]) {
      expect(isDemoOnlyConflictPath(realPath), isFalse, reason: realPath);
    }
  });

  testWidgets(
    'configured builds land every demo route on the real check screen',
    (WidgetTester tester) async {
      final List<String> paths = demoPaths();
      await open(tester, paths.first);

      // The guard redirects before any demo builder runs.
      expect(find.byType(ConflictCheckScreen), findsOneWidget);
      expect(find.byType(ConflictWaiverStatusScreen), findsNothing);

      for (final String path in paths.skip(1)) {
        router!.go(path);
        await tester.pumpAndSettle();
        expect(find.byType(ConflictCheckScreen), findsOneWidget, reason: path);
      }

      // The three demo entry links are hidden on the real check screen.
      expect(find.text('Waivers'), findsNothing);
      expect(find.text('Conflict Resolution Overview'), findsNothing);
      expect(find.text('Take action'), findsNothing);

      // The two real conflict surfaces stay reachable.
      router!.go(AppRoutes.conflictsDisclose);
      await tester.pumpAndSettle();
      expect(find.byType(DisclosureWizardScreen), findsOneWidget);
      expect(find.text('Identify Matter'), findsOneWidget);
    },
  );

  testWidgets('local-only builds keep the demo routes and their entry links', (
    WidgetTester tester,
  ) async {
    await resetServiceLocator();
    configureDependencies();
    serviceLocator<ActiveOrgStore>().select('org-demo-1');

    await open(tester, AppRoutes.conflictsWaivers);
    expect(find.byType(ConflictWaiverStatusScreen), findsOneWidget);

    await open(tester, AppRoutes.conflictsCheck);
    expect(find.text('Waivers'), findsOneWidget);
    expect(find.text('Conflict Resolution Overview'), findsOneWidget);
    expect(find.text('Take action'), findsOneWidget);
  });
}
