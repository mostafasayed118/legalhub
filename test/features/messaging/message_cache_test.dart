import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/pagination.dart';
import 'package:legalhub/features/messaging/domain/message.dart';
import 'package:legalhub/features/messaging/domain/message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message_realtime_event.dart';
import 'package:legalhub/features/messaging/domain/message_thread.dart';
import 'package:legalhub/features/messaging/presentation/message_cubit.dart';

class _SpyMessageGateway implements MessageGateway {
  int fetches = 0;

  @override
  Future<Result<List<MessageThread>>> fetchThreads({String? matterId}) async {
    fetches++;
    return const Success<List<MessageThread>>(<MessageThread>[]);
  }

  @override
  Future<Result<List<MessageThread>>> searchThreads(
    String query, {
    int limit = kSearchPageSize,
  }) {
    throw UnimplementedError('search reads are outside the list cache');
  }

  @override
  Future<Result<List<Message>>> fetchMessages(String threadId) {
    throw UnimplementedError('message rows are outside the list cache');
  }

  @override
  Future<Result<Message>> sendMessage(
    String threadId,
    String body, {
    String? authorDisplayName,
  }) {
    throw UnimplementedError('message writes are outside the list cache');
  }

  @override
  Stream<MessageRealtimeEvent> watchMessages(String threadId) {
    throw UnimplementedError('realtime reads are outside the list cache');
  }
}

void main() {
  group('MessageCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyMessageGateway gateway = _SpyMessageGateway();
      final MessageCubit cubit = MessageCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyMessageGateway gateway = _SpyMessageGateway();
      final MessageCubit cubit = MessageCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
