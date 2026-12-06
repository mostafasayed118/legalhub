import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:legalhub/app/router.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/roles/user_role.dart';
import 'package:legalhub/features/discussions/presentation/discussion_list_screen.dart';
import 'package:legalhub/features/messaging/presentation/message_list_screen.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The completeness-audit finding: `/discussions` shipped with no in-app
/// entry point. These tests pin the entry that closes it — an AppBar action
/// on the messaging list that pushes the discussions route — on both the
/// compact and the two-pane layouts (each owns its own AppBar).
void main() {
  tearDown(resetServiceLocator);

  Future<void> pumpMessages(WidgetTester tester, Size size) async {
    configureDependencies();
    final GoRouter router = GoRouter(
      initialLocation: AppRoutes.messages,
      routes: <RouteBase>[
        GoRoute(
          path: AppRoutes.messages,
          builder: (BuildContext context, GoRouterState state) =>
              MessageListScreen(
                capabilities: roleCapabilities[UserRole.client]!,
              ),
        ),
        GoRoute(
          path: AppRoutes.discussions,
          builder: (BuildContext context, GoRouterState state) =>
              const DiscussionListScreen(),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
  }

  group('messages → discussions entry', () {
    testWidgets('the compact list AppBar opens the discussions route', (
      tester,
    ) async {
      await pumpMessages(tester, const Size(400, 900));

      await tester.tap(find.byTooltip('Discussions'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscussionListScreen), findsOneWidget);
    });

    testWidgets('the two-pane AppBar keeps the same discussions entry', (
      tester,
    ) async {
      await pumpMessages(tester, const Size(1200, 900));

      await tester.tap(find.byTooltip('Discussions'));
      await tester.pumpAndSettle();

      expect(find.byType(DiscussionListScreen), findsOneWidget);
    });
  });
}
