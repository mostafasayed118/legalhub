import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/legalhub_theme.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// The dominant widget-test pump pattern (audit Fix 5, wave 2 survey):
/// DI → tall surface → `MaterialApp` with the app delegates → settle.
///
/// [setUp] runs before [configureDependencies] so a test can pre-register a
/// gateway/posture override and have it win over the env-less fakes. Pass
/// `configure: false` when [setUp] owns the whole locator (the library
/// gateway-override pattern).
Future<void> pumpApp(
  WidgetTester tester, {
  required Widget home,
  Size? size = const Size(800, 1600),
  Locale? locale,
  double textScale = 1.0,
  Future<void> Function()? setUp,
  Future<void> Function()? afterConfigure,
  bool configure = true,
  bool settle = true,
}) async {
  if (setUp != null) {
    await setUp();
  }
  if (configure) {
    configureDependencies();
  }
  if (afterConfigure != null) {
    await afterConfigure();
  }
  if (size != null) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  final Locale effectiveLocale = locale ?? const Locale('en');
  await tester.pumpWidget(
    MaterialApp(
      // Mirror the production wiring in main.dart so theme-driven layout
      // (e.g. button minimumSize) actually applies in widget tests.
      theme: LegalHubTheme.forBrightness(
        Brightness.light,
        locale: effectiveLocale,
      ),
      darkTheme: LegalHubTheme.forBrightness(
        Brightness.dark,
        locale: effectiveLocale,
      ),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: home,
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  }
}
