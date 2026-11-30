import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/video/domain/video_gateway.dart';
import 'package:legalhub/features/video/domain/video_room_controller.dart';
import 'package:legalhub/features/video/domain/video_session.dart';
import 'package:legalhub/features/video/domain/video_token.dart';
import 'package:legalhub/features/video/presentation/video_call_cubit.dart';
import 'package:legalhub/features/video/presentation/video_call_state.dart';

/// Records lifecycle order so the disconnect-then-dispose invariant is
/// provable without a native WebRTC engine.
class _SpyRoomController implements VideoRoomController {
  _SpyRoomController({this.connectGate});

  final List<String> calls = <String>[];
  final Completer<void>? connectGate;
  bool failDisconnect = false;

  @override
  bool get cameraEnabled => true;

  @override
  bool get microphoneEnabled => true;

  @override
  Future<void> connect(String url, String token) async {
    calls.add('connect:$url:$token');
    await connectGate?.future;
  }

  @override
  Future<void> disconnect() async {
    calls.add('disconnect');
    if (failDisconnect) {
      throw StateError('already gone');
    }
  }

  @override
  Future<void> dispose() async {
    calls.add('dispose');
  }

  @override
  Future<void> setMedia({
    required bool camera,
    required bool microphone,
  }) async {
    calls.add('media:$camera:$microphone');
  }
}

class _SpyVideoGateway implements VideoGateway {
  final List<String> calls = <String>[];
  bool failMarkLive = false;

  @override
  Future<Result<List<VideoSession>>> fetchSessions() async =>
      const Result<List<VideoSession>>.success(<VideoSession>[]);

  @override
  Future<Result<String>> createSession({
    String? matterId,
    String? bookingId,
    DateTime? scheduledAt,
  }) async => const Result<String>.success('v-new');

  @override
  Future<Result<VideoToken>> fetchToken(String sessionId) async =>
      const Result<VideoToken>.success(_token);

  @override
  Future<Result<void>> markLive(String id) async {
    calls.add('markLive:$id');
    if (failMarkLive) {
      throw StateError('denied');
    }
    return const Result<void>.success(null);
  }

  @override
  Future<Result<void>> end(String id) async {
    calls.add('end:$id');
    return const Result<void>.success(null);
  }
}

final VideoSession _session = VideoSession(
  id: 'v1',
  organizationId: 'org-1',
  roomName: 'room_abcdef0123456789',
  status: VideoSessionStatus.scheduled,
  scheduledAt: DateTime.utc(2026, 10, 25, 10),
);

const VideoToken _token = VideoToken(
  url: 'wss://livekit.example',
  token: 'jwt-token',
  room: 'room_abcdef0123456789',
);

VideoCallCubit _cubit(
  _SpyRoomController controller,
  _SpyVideoGateway gateway, {
  bool canEnd = false,
  VideoSession? session,
}) => VideoCallCubit(
  controller: controller,
  gateway: gateway,
  session: session ?? _session,
  token: _token,
  canEnd: canEnd,
);

void main() {
  group('VideoCallCubit (RED — Fix 1)', () {
    test('connect creates and connects the room through the seam', () async {
      final _SpyRoomController controller = _SpyRoomController();
      final VideoCallCubit cubit = _cubit(controller, _SpyVideoGateway());
      addTearDown(cubit.close);

      await cubit.connect();

      expect(
        controller.calls,
        contains('connect:wss://livekit.example:jwt-token'),
      );
      expect(cubit.state.status, VideoCallStatus.connected);
    });

    test(
      'a scheduled session is marked live exactly once on connect',
      () async {
        final _SpyVideoGateway gateway = _SpyVideoGateway();
        final VideoCallCubit cubit = _cubit(_SpyRoomController(), gateway);
        addTearDown(cubit.close);

        await cubit.connect();

        expect(gateway.calls, <String>['markLive:v1']);
      },
    );

    test(
      'leaving tears down the room and ends a creatable session once',
      () async {
        final _SpyRoomController controller = _SpyRoomController();
        final _SpyVideoGateway gateway = _SpyVideoGateway();
        final VideoCallCubit cubit = _cubit(controller, gateway, canEnd: true);
        addTearDown(cubit.close);
        await cubit.connect();

        await cubit.leave();

        expect(gateway.calls, <String>['markLive:v1', 'end:v1']);
        expect(controller.calls, contains('disconnect'));
        expect(controller.calls, contains('dispose'));
        expect(
          controller.calls.indexOf('disconnect'),
          lessThan(controller.calls.indexOf('dispose')),
        );
        expect(cubit.state.status, VideoCallStatus.leaving);
      },
    );

    test('leaving a session the caller cannot end does not call end', () async {
      final _SpyVideoGateway gateway = _SpyVideoGateway();
      final VideoCallCubit cubit = _cubit(_SpyRoomController(), gateway);
      addTearDown(cubit.close);
      await cubit.connect();

      await cubit.leave();

      expect(gateway.calls, <String>['markLive:v1']);
    });

    test(
      'teardown is disconnect-then-dispose even when disconnect throws',
      () async {
        final _SpyRoomController controller = _SpyRoomController()
          ..failDisconnect = true;
        final VideoCallCubit cubit = _cubit(controller, _SpyVideoGateway());
        addTearDown(cubit.close);
        await cubit.connect();

        await cubit.leave();

        expect(controller.calls, contains('disconnect'));
        expect(controller.calls, contains('dispose'));
        expect(
          controller.calls.indexOf('disconnect'),
          lessThan(controller.calls.indexOf('dispose')),
        );
      },
    );

    test(
      'a failed connect renders failure and never marks the session live',
      () async {
        final _SpyRoomController controller = _SpyRoomController(
          connectGate: Completer<void>(),
        );
        controller.connectGate!.completeError(StateError('no media'));
        final _SpyVideoGateway gateway = _SpyVideoGateway();
        final VideoCallCubit cubit = _cubit(controller, gateway);
        addTearDown(cubit.close);

        await cubit.connect();

        expect(cubit.state.status, VideoCallStatus.failed);
        expect(gateway.calls, isEmpty);
        expect(controller.calls, contains('disconnect'));
        expect(controller.calls, contains('dispose'));
        expect(
          controller.calls.indexOf('disconnect'),
          lessThan(controller.calls.indexOf('dispose')),
        );
      },
    );
  });
}
