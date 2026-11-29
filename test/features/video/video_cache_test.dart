import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/matters/data/fake_matter_gateway.dart';
import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_session.dart';
import 'package:legalhub/features/video/domain/video_token.dart';
import 'package:legalhub/features/video/presentation/video_cubit.dart';

class _SpyVideoGateway implements VideoGateway {
  int fetches = 0;

  @override
  Future<Result<List<VideoSession>>> fetchSessions() async {
    fetches++;
    return const Success<List<VideoSession>>(<VideoSession>[]);
  }

  @override
  Future<Result<String>> createSession({
    String? matterId,
    String? bookingId,
    DateTime? scheduledAt,
  }) async {
    return const Result<String>.success('v-new');
  }

  @override
  Future<Result<VideoToken>> fetchToken(String sessionId) {
    throw UnimplementedError('token reads are outside the list cache');
  }

  @override
  Future<Result<void>> markLive(String id) {
    throw UnimplementedError('lifecycle writes are outside this test');
  }

  @override
  Future<Result<void>> end(String id) async {
    return const Result<void>.success(null);
  }
}

void main() {
  group('VideoCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyVideoGateway gateway = _SpyVideoGateway();
      final VideoCubit cubit = VideoCubit(gateway, FakeMatterGateway());
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test(
      'an own write invalidates and the next re-navigation is a cache hit',
      () async {
        final _SpyVideoGateway gateway = _SpyVideoGateway();
        final VideoCubit cubit = VideoCubit(gateway, FakeMatterGateway());
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetches, 1);

        final Object? error = await cubit.create();
        expect(error, isNull);

        await cubit.load();
        expect(gateway.fetches, 2, reason: 'the write invalidated the cache');

        await cubit.load();
        expect(
          gateway.fetches,
          2,
          reason: 'the re-navigation is now a cache hit',
        );
      },
    );
  });
}
