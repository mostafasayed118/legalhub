import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/features/conflicts/presentation/partner_notification_settings_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

void main() {
  tearDown(resetServiceLocator);

  group('PartnerNotificationSettingsScreen (W5)', () {
    testWidgets('renders the groups, channels and schedules', (tester) async {
      await pumpApp(
        tester,
        home: const PartnerNotificationSettingsScreen(),
        size: const Size(800, 2600),
      );

      expect(find.text('Partner notifications'), findsOneWidget);
      expect(find.text('Global quiet mode'), findsOneWidget);
      expect(find.text('Critical compliance'), findsOneWidget);
      expect(find.text('Case intelligence'), findsOneWidget);
      expect(find.text('Practice management'), findsOneWidget);
      expect(find.text('Conflict alerts'), findsOneWidget);
      expect(find.text('Ethical wall breaches'), findsOneWidget);
      expect(find.text('New filings'), findsOneWidget);
      expect(find.text('Referral inquiries'), findsOneWidget);
      expect(find.text('Immediate'), findsNWidgets(5));
      expect(find.text('Daily digest'), findsNWidgets(3));
      expect(find.text('Weekly'), findsOneWidget);
    });

    testWidgets('quiet mode disables every channel switch', (tester) async {
      await pumpApp(
        tester,
        home: const PartnerNotificationSettingsScreen(),
        size: const Size(800, 2600),
      );

      await tester.tap(find.byType(Switch).first);
      await tester.pumpAndSettle();

      final List<Switch> switches = tester
          .widgetList<Switch>(find.byType(Switch))
          .toList();
      expect(switches, hasLength(10));
      expect(switches.first.value, isTrue);
      for (final Switch channel in switches.skip(1)) {
        expect(channel.value, isFalse);
        expect(channel.onChanged, isNull);
      }
    });

    testWidgets('Save preferences renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const PartnerNotificationSettingsScreen(),
        size: const Size(800, 2600),
      );

      await tester.ensureVisible(find.text('Save preferences'));
      await tester.tap(find.text('Save preferences'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });
  });
}
