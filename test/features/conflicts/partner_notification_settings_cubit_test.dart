import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_partner_notification_settings_gateway.dart';
import 'package:legalhub/features/conflicts/domain/partner_notification_settings.dart';
import 'package:legalhub/features/conflicts/presentation/partner_notification_settings_cubit.dart';

void main() {
  group('PartnerNotificationSettingsCubit', () {
    test('load exposes the nine channels and their defaults', () async {
      final PartnerNotificationSettingsCubit cubit =
          PartnerNotificationSettingsCubit(
            FakePartnerNotificationSettingsGateway(),
          );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<PartnerNotificationSettings>>());
      final PartnerNotificationSettings settings =
          (cubit.state.view as ViewSuccess<PartnerNotificationSettings>).data;
      expect(settings.channels, hasLength(9));
      expect(cubit.state.toggles, hasLength(9));
      expect(cubit.state.quietMode, isFalse);
      expect(cubit.state.isEnabled('conflict-alerts'), isTrue);
      expect(cubit.state.isEnabled('deposition-alerts'), isFalse);
    });

    test('toggle flips a channel and reset restores the defaults', () async {
      final PartnerNotificationSettingsCubit cubit =
          PartnerNotificationSettingsCubit(
            FakePartnerNotificationSettingsGateway(),
          );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.toggle('conflict-alerts');
      expect(cubit.state.isEnabled('conflict-alerts'), isFalse);

      cubit.toggle('deposition-alerts');
      expect(cubit.state.isEnabled('deposition-alerts'), isTrue);

      cubit.reset();
      expect(cubit.state.isEnabled('conflict-alerts'), isTrue);
      expect(cubit.state.isEnabled('deposition-alerts'), isFalse);
    });

    test(
      'quiet mode silences every channel without losing the toggles',
      () async {
        final PartnerNotificationSettingsCubit cubit =
            PartnerNotificationSettingsCubit(
              FakePartnerNotificationSettingsGateway(),
            );
        addTearDown(cubit.close);
        await cubit.load();

        cubit.setQuietMode(true);
        expect(cubit.state.isEnabled('conflict-alerts'), isFalse);
        expect(cubit.state.isEnabled('billing-milestones'), isFalse);
        expect(cubit.state.toggles['conflict-alerts'], isTrue);

        cubit.setQuietMode(false);
        expect(cubit.state.isEnabled('conflict-alerts'), isTrue);
      },
    );
  });
}
