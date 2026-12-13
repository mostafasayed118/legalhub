import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/profile/domain/account_gateway.dart';
import 'package:legalhub/features/profile/domain/password_gateway.dart';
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
    testWidgets('a failed save renders the localized fallback in Arabic '
        '(LH-AUD-005)', (tester) async {
      await pumpApp(
        tester,
        size: const Size(800, 1600),
        locale: const Locale('ar'),
        home: const AccountScreen(initialDisplayName: 'Demo user'),
        setUp: () async {
          serviceLocator.registerLazySingleton<AccountGateway>(
            () => _FailingAccountGateway(),
          );
        },
      );

      await tester.enterText(find.byType(TextField).first, 'Nour Hassan');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'حفظ'));
      await tester.pumpAndSettle();

      expect(
        find.text('تعذّر حفظ ملفك الشخصي. حاول مرة أخرى.'),
        findsOneWidget,
      );
      expect(find.text('Raw save failure'), findsNothing);
    });

    testWidgets('a failed password change renders the localized fallback in '
        'Arabic (LH-AUD-005)', (tester) async {
      await pumpApp(
        tester,
        size: const Size(800, 1600),
        locale: const Locale('ar'),
        home: const AccountScreen(initialDisplayName: 'Demo user'),
        setUp: () async {
          serviceLocator.registerLazySingleton<PasswordGateway>(
            () => _FailingPasswordGateway(),
          );
        },
      );

      await tester.enterText(find.byType(TextField).at(1), 'Str0ng!Passw0rd');
      await tester.enterText(find.byType(TextField).at(2), 'Str0ng!Passw0rd');
      await tester.pump();
      await tester.tap(find.widgetWithText(FilledButton, 'تغيير كلمة المرور'));
      await tester.pumpAndSettle();

      expect(
        find.text('تعذّر تغيير كلمة المرور. حاول مرة أخرى.'),
        findsOneWidget,
      );
      expect(find.text('Raw password failure'), findsNothing);
    });
  });
}

class _FailingAccountGateway implements AccountGateway {
  @override
  Future<Result<void>> updateDisplayName(String displayName) async {
    return const Result<void>.failure(
      AppError(code: 'account_save_failed', userMessage: 'Raw save failure'),
    );
  }

  @override
  Future<Result<void>> deleteAccount() async {
    return const Result<void>.failure(
      AppError(code: 'account_save_failed', userMessage: 'Raw save failure'),
    );
  }
}

class _FailingPasswordGateway implements PasswordGateway {
  @override
  Future<Result<void>> changePassword(String newPassword) async {
    return const Result<void>.failure(
      AppError(
        code: 'password_change_failed',
        userMessage: 'Raw password failure',
      ),
    );
  }
}
