import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/notifications/domain/notification.dart';
import 'package:legalhub/features/notifications/domain/notification_gateway.dart';
import 'package:legalhub/features/notifications/presentation/notification_cubit.dart';

class _SpyNotificationGateway implements NotificationGateway {
  int fetchCalls = 0;
  int markCalls = 0;

  @override
  Future<Result<List<Notification>>> fetchNotifications() async {
    fetchCalls++;
    return const Success<List<Notification>>(<Notification>[]);
  }

  @override
  Future<Result<int>> markNotificationsRead(List<String> ids) async {
    markCalls++;
    return const Success<int>(1);
  }
}

void main() {
  group('NotificationCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyNotificationGateway gateway = _SpyNotificationGateway();
      final NotificationCubit cubit = NotificationCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetchCalls, 1);
    });

    test(
      'markRead invalidates and the next re-navigation is a cache hit',
      () async {
        final _SpyNotificationGateway gateway = _SpyNotificationGateway();
        final NotificationCubit cubit = NotificationCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetchCalls, 1);

        await cubit.markRead('n-1');
        expect(gateway.markCalls, 1);

        await cubit.load();
        expect(gateway.fetchCalls, 2, reason: 'markRead invalidated the cache');

        await cubit.load();
        expect(
          gateway.fetchCalls,
          2,
          reason: 'the re-navigation is now a cache hit',
        );
      },
    );
  });
}
