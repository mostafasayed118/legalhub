import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/discussions/data/fake_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion_realtime_event.dart';
import 'package:legalhub/features/discussions/presentation/discussion_thread_cubit.dart';

final DiscussionThread _thread = DiscussionThread(
  id: 'discussion-1',
  title: 'Regulatory Compliance Audit',
  matterRef: '#2024-082',
  participants: const <String>['Marcus Vance', 'Elena Rodriguez'],
  preview: 'A seeded preview.',
  lastActivityAt: DateTime(2024, 10, 24, 11),
);

DiscussionPost _post(String id, String body) => DiscussionPost(
  id: id,
  authorName: 'Marcus Vance',
  sentAt: DateTime(2024, 10, 24, 10),
  body: body,
);

final DiscussionThreadDetail _detail = DiscussionThreadDetail(
  thread: _thread,
  posts: <DiscussionPost>[
    _post('post-1', 'One'),
    _post('post-2', 'Two'),
    _post('post-3', 'Three'),
  ],
);

/// Controllable discussion seam: answers the read with one fixed transcript,
/// records the write/live calls, and lets the test drive stream events.
class _StubDiscussionGateway implements DiscussionGateway {
  _StubDiscussionGateway({
    DiscussionThreadDetail? detail,
    this.sendResult,
    this.watchStream = const Stream<DiscussionRealtimeEvent>.empty(),
  }) : detail = detail ?? _detail;

  DiscussionThreadDetail detail;
  Result<DiscussionPost>? sendResult;
  final Stream<DiscussionRealtimeEvent> watchStream;

  int fetchCalls = 0;
  int sendCalls = 0;
  int watchCalls = 0;
  String? sentThreadId;
  String? sentBody;
  String? sentAuthor;
  String? watchedThreadId;

  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async =>
      Result<List<DiscussionThread>>.success(<DiscussionThread>[_thread]);

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async {
    fetchCalls++;
    return Result<DiscussionThreadDetail>.success(detail);
  }

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
  }) async {
    sendCalls++;
    sentThreadId = threadId;
    sentBody = body;
    sentAuthor = authorDisplayName;
    return sendResult ??
        Result<DiscussionPost>.failure(
          const AppError(code: 'unused', userMessage: 'unused'),
        );
  }

  @override
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId) {
    watchCalls++;
    watchedThreadId = threadId;
    return watchStream;
  }
}

void main() {
  group('DiscussionThreadCubit', () {
    test('load exposes the design transcript', () async {
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(
        FakeDiscussionGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load('discussion-1');

      expect(cubit.state.view, isA<ViewSuccess<DiscussionThreadDetail>>());
      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(detail.posts, hasLength(3));
      expect(detail.posts.first.authorName, 'Marcus Vance');
      expect(
        detail.posts.first.attachments.single.fileName,
        'Exhibit_A_v2.pdf',
      );
      expect(detail.posts[1].isOwnPost, isTrue);
      expect(detail.posts[1].citation?.label, 'SEC Rule 14a-8');
      expect(detail.posts.last.flagged, isTrue);
    });

    test('an unknown thread id yields ViewError', () async {
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(
        FakeDiscussionGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load('discussion-does-not-exist');

      expect(cubit.state.view, isA<ViewError<DiscussionThreadDetail>>());
    });

    test('send appends the gateway-persisted post', () async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        sendResult: Result<DiscussionPost>.success(_post('sent-1', 'Sent')),
      );
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);
      await cubit.load('discussion-1');

      final Future<void> sending = cubit.send(
        'discussion-1',
        '  Cross-checked the 10-Q.  ',
        authorDisplayName: 'Demo user',
      );
      expect(cubit.state.sending, isTrue);
      await sending;

      expect(cubit.state.sending, isFalse);
      expect(cubit.state.sendError, isNull);
      expect(gateway.sentThreadId, 'discussion-1');
      expect(gateway.sentBody, 'Cross-checked the 10-Q.');
      expect(gateway.sentAuthor, 'Demo user');
      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(
        detail.posts.map((DiscussionPost post) => post.id),
        contains('sent-1'),
      );
    });

    test('send surfaces a failure inline and keeps the transcript', () async {
      const AppError denied = AppError(
        code: 'message_send_denied',
        userMessage: 'You do not have permission to send messages here.',
        kind: AppErrorKind.denied,
      );
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        sendResult: const Result<DiscussionPost>.failure(denied),
      );
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);
      await cubit.load('discussion-1');

      await cubit.send('discussion-1', 'Hello');

      expect(cubit.state.sending, isFalse);
      expect(cubit.state.sendError, denied);
      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(detail.posts, hasLength(3));
    });

    test(
      'send rejects a body over the server cap without a round-trip',
      () async {
        final _StubDiscussionGateway gateway = _StubDiscussionGateway();
        final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
        addTearDown(cubit.close);
        await cubit.load('discussion-1');

        await cubit.send(
          'discussion-1',
          'x' * (DiscussionThreadCubit.maxPostLength + 1),
        );

        expect(gateway.sendCalls, 0);
        expect(cubit.state.sending, isFalse);
        expect(cubit.state.sendError?.code, 'message_too_long');
      },
    );

    test('send ignores blank bodies', () async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway();
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);
      await cubit.load('discussion-1');

      await cubit.send('discussion-1', '   ');

      expect(gateway.sendCalls, 0);
      expect(cubit.state.sending, isFalse);
    });

    test('a send before load is buffered into the next read', () async {
      final DiscussionPost sent = _post('sent-early', 'Early');
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        sendResult: Result<DiscussionPost>.success(sent),
      );
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);

      await cubit.send('discussion-1', 'Early');
      await cubit.load('discussion-1');

      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(
        detail.posts.map((DiscussionPost post) => post.id),
        contains('sent-early'),
      );
    });

    test('live inserts append once and dedupe by id', () async {
      final StreamController<DiscussionRealtimeEvent> controller =
          StreamController<DiscussionRealtimeEvent>.broadcast();
      addTearDown(controller.close);
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        watchStream: controller.stream,
      );
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);
      await cubit.load('discussion-1');
      await cubit.subscribe('discussion-1');

      controller.add(DiscussionLiveInsert(_post('live-1', 'Live row')));
      await pumpEventQueue();
      controller.add(DiscussionLiveInsert(_post('live-1', 'Live row')));
      await pumpEventQueue();

      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(detail.posts, hasLength(4));
      expect(detail.posts.last.body, 'Live row');
      expect(gateway.watchedThreadId, 'discussion-1');
    });

    test('a live reconnect re-backfills via the read path', () async {
      final StreamController<DiscussionRealtimeEvent> controller =
          StreamController<DiscussionRealtimeEvent>.broadcast();
      addTearDown(controller.close);
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        watchStream: controller.stream,
      );
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(gateway);
      addTearDown(cubit.close);
      await cubit.load('discussion-1');
      await cubit.subscribe('discussion-1');
      expect(gateway.fetchCalls, 1);

      controller.add(const DiscussionLiveReconnected());
      await pumpEventQueue();

      expect(gateway.fetchCalls, 2);
    });

    test('close cancels the live subscription', () async {
      final StreamController<DiscussionRealtimeEvent> controller =
          StreamController<DiscussionRealtimeEvent>.broadcast();
      addTearDown(controller.close);
      bool cancelled = false;
      controller.onCancel = () => cancelled = true;
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(
        _StubDiscussionGateway(watchStream: controller.stream),
      );
      await cubit.load('discussion-1');
      await cubit.subscribe('discussion-1');

      await cubit.close();

      expect(cancelled, isTrue);
    });
  });
}
