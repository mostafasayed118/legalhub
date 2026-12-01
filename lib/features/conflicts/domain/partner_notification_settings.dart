/// Demo domain for the Stitch "Partner Notification Settings" (W5 of the Phase
/// 10 gap plan): the three channel groups, the schedules and the quiet mode.
library;

enum NotificationGroup { compliance, caseIntelligence, practiceManagement }

class NotificationChannel {
  const NotificationChannel({
    required this.id,
    required this.group,
    required this.defaultEnabled,
  });

  final String id;
  final NotificationGroup group;
  final bool defaultEnabled;
}

class PartnerNotificationSettings {
  const PartnerNotificationSettings({
    required this.channels,
    required this.quietMode,
  });

  final List<NotificationChannel> channels;
  final bool quietMode;

  Map<String, bool> get defaults => <String, bool>{
    for (final NotificationChannel channel in channels)
      channel.id: channel.defaultEnabled,
  };
}

abstract interface class PartnerNotificationSettingsGateway {
  Future<PartnerNotificationSettings> load();
}
