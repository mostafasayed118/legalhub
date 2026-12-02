import 'package:legalhub/features/conflicts/domain/partner_notification_settings.dart';

/// In-memory notification settings mirroring the Stitch sample: nine channels
/// across the three groups, all enabled except the deposition digest.
class FakePartnerNotificationSettingsGateway
    implements PartnerNotificationSettingsGateway {
  FakePartnerNotificationSettingsGateway();

  @override
  Future<PartnerNotificationSettings> load() async {
    return const PartnerNotificationSettings(
      quietMode: false,
      channels: <NotificationChannel>[
        NotificationChannel(
          id: 'conflict-alerts',
          group: NotificationGroup.compliance,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'wall-breaches',
          group: NotificationGroup.compliance,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'statutory-updates',
          group: NotificationGroup.compliance,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'new-filings',
          group: NotificationGroup.caseIntelligence,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'court-rulings',
          group: NotificationGroup.caseIntelligence,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'deposition-alerts',
          group: NotificationGroup.caseIntelligence,
          defaultEnabled: false,
        ),
        NotificationChannel(
          id: 'billing-milestones',
          group: NotificationGroup.practiceManagement,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'invoice-approvals',
          group: NotificationGroup.practiceManagement,
          defaultEnabled: true,
        ),
        NotificationChannel(
          id: 'referral-inquiries',
          group: NotificationGroup.practiceManagement,
          defaultEnabled: true,
        ),
      ],
    );
  }
}
