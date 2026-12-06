import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/profile/presentation/account_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

/// Behavioural coverage for `/settings/account` (the completeness-audit
/// finding: the screen rendered only through the accessibility/router
/// harness; no widget test exercised its sections, save path or danger
/// entry).
void main() {
  tearDown(resetServiceLocator);

  Future<void> pumpAccount(WidgetTester tester) {
    return pumpApp(
      tester,
      home: const AccountScreen(initialDisplayName: 'Demo user'),
      size: const Size(800, 1600),
    );
  }

  group('AccountScreen', () {
    testWidgets('renders the profile, password and danger sections', (
      tester,
    ) async {
      await pumpAccount(tester);

      expect(find.text('Account'), findsOneWidget);
      expect(find.text('Edit profile'), findsOneWidget);
      // Card heading and primary button share the label.
      expect(find.text('Change password'), findsNWidgets(2));
      expect(find.text('Danger zone'), findsOneWidget);
      expect(find.text('Delete account'), findsOneWidget);
      expect(find.text('Demo user'), findsOneWidget);
    });

    testWidgets('saving a new display name shows the saved note', (
      tester,
    ) async {
      await pumpAccount(tester);

      await tester.enterText(find.byType(TextField).first, 'Nour Hassan');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();

      expect(find.text('Profile saved.'), findsOneWidget);
    });

    testWidgets('a too-short display name leaves Save disabled', (
      tester,
    ) async {
      await pumpAccount(tester);

      await tester.enterText(find.byType(TextField).first, 'A');
      await tester.pump();

      final FilledButton save = tester.widget<FilledButton>(
        find.widgetWithText(FilledButton, 'Save'),
      );
      expect(save.onPressed, isNull);
    });

    testWidgets('the danger tile opens the deletion sheet', (tester) async {
      await pumpAccount(tester);

      await tester.tap(find.text('Delete account'));
      await tester.pumpAndSettle();

      expect(find.text('Type DELETE to confirm'), findsOneWidget);
      expect(find.text('Permanently delete my account'), findsOneWidget);
    });
  });
}
