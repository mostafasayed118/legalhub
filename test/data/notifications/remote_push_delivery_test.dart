import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/data/notifications/remote_push_delivery.dart';
import 'package:legalhub/features/notifications/domain/notification.dart';
import 'package:legalhub/features/notifications/domain/push_delivery.dart';

Notification _notification() => Notification(
  id: 'n-1',
  category: NotificationCategory.activity,
  type: 'matter_updated',
  summary: 'A matter changed.',
  serverTimestamp: DateTime.utc(2026, 1, 2, 3, 4, 5),
  isRead: false,
);

void main() {
  group('RemotePushDelivery (LH-AUD-002)', () {
    test('posts the notification payload to the configured endpoint', () async {
      Uri? seenEndpoint;
      Map<String, Object?>? seenPayload;
      final RemotePushDelivery delivery = RemotePushDelivery(
        endpoint: Uri.parse('https://push.example.invalid/deliver'),
        transport: (Uri endpoint, Map<String, Object?> payload) async {
          seenEndpoint = endpoint;
          seenPayload = payload;
        },
      );

      await delivery.deliver(_notification());

      expect(delivery.isConfigured, isTrue);
      expect(seenEndpoint.toString(), 'https://push.example.invalid/deliver');
      expect(seenPayload!['notification_id'], 'n-1');
      expect(seenPayload!['category'], 'activity');
      expect(seenPayload!['type'], 'matter_updated');
      expect(seenPayload!['summary'], 'A matter changed.');
      expect(seenPayload!['is_read'], isFalse);
      expect(
        seenPayload!['server_timestamp'],
        DateTime.utc(2026, 1, 2, 3, 4, 5).toIso8601String(),
      );
    });

    test('a throwing transport never escapes deliver', () async {
      final RemotePushDelivery delivery = RemotePushDelivery(
        endpoint: Uri.parse('https://push.example.invalid/deliver'),
        transport: (Uri endpoint, Map<String, Object?> payload) async {
          throw StateError('transport down');
        },
      );

      await delivery.deliver(_notification());
    });
  });

  group('buildPushDelivery (LH-AUD-002)', () {
    test(
      'empty endpoint resolves to the inert no-op (today\'s behavior)',
      () async {
        final PushDelivery delivery = buildPushDelivery();

        expect(delivery, isA<NoopPushDelivery>());
        expect(delivery.isConfigured, isFalse);
        // Inert: completing without any transport configured at all.
        await delivery.deliver(_notification());
      },
    );

    test('configured endpoint routes through the injected transport', () async {
      Map<String, Object?>? seenPayload;
      final PushDelivery delivery = buildPushDelivery(
        endpoint: 'https://push.example.invalid/deliver',
        transport: (Uri endpoint, Map<String, Object?> payload) async {
          seenPayload = payload;
        },
      );

      await delivery.deliver(_notification());

      expect(delivery, isA<RemotePushDelivery>());
      expect(delivery.isConfigured, isTrue);
      expect(seenPayload!['notification_id'], 'n-1');
    });
  });
}
