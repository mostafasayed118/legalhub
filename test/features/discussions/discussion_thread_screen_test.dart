import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/app/service_locator.dart';
import 'package:legalhub/core/backend_posture.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion_realtime_event.dart';
import 'package:legalhub/features/discussions/presentation/discussion_thread_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/pump_app.dart';

final DiscussionThread _thread = DiscussionThread(
  id: 'discussion-1',
  title: 'Regulatory Compliance Audit',
  matterRef: '#2024-082',
  participants: const <String>['Marcus Vance', 'Elena Rodriguez'],
  preview: 'A seeded preview.',
  lastActivityAt: DateTime(2024, 10, 24, 11),
);

final DiscussionThreadDetail _detail = DiscussionThreadDetail(
  thread: _thread,
  posts: <DiscussionPost>[
    DiscussionPost(
      id: 'seed-1',
      authorName: 'Marcus Vance',
      sentAt: DateTime(2024, 10, 24, 10),
      body: 'Seeded transcript row',
    ),
  ],
);

/// Controllable discussion seam: serves one deterministic transcript and
/// records the composer's write so a widget test can assert what the
/// gateway actually received.
class _StubDiscussionGateway implements DiscussionGateway {
  _StubDiscussionGateway({this.sendResult});

  Result<DiscussionPost>? sendResult;

  int sendCalls = 0;
  String? sentThreadId;
  String? sentBody;

  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async =>
      Result<List<DiscussionThread>>.success(<DiscussionThread>[_thread]);

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async =>
      Result<DiscussionThreadDetail>.success(_detail);

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
  }) async {
    sendCalls++;
    sentThreadId = threadId;
    sentBody = body;
    return sendResult ??
        Result<DiscussionPost>.success(
          DiscussionPost(
            id: 'sent-1',
            authorName: 'You',
            isOwnPost: true,
            sentAt: DateTime(2024, 10, 24, 12),
            body: body,
          ),
        );
  }

  @override
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId) =>
      const Stream<DiscussionRealtimeEvent>.empty();
}

void main() {
  tearDown(resetServiceLocator);

  group('DiscussionThreadScreen', () {
    testWidgets('renders the header, posts, citation and flag', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
      );

      // AppBar fallback when a deep link carries no title.
      expect(find.text('Discussion'), findsOneWidget);
      expect(find.text('Regulatory Compliance Audit'), findsOneWidget);
      expect(find.text('Matter #2024-082 · 4 participants'), findsOneWidget);
      expect(find.text('Oct 24, 2024'), findsOneWidget);
      expect(find.text('Marcus Vance'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);
      expect(find.text('Exhibit_A_v2.pdf'), findsOneWidget);
      expect(find.text('SEC Rule 14a-8'), findsOneWidget);
      expect(find.text('Regulatory Filing Library'), findsOneWidget);
      expect(find.text('View full text'), findsOneWidget);
      expect(find.text('Flagged for review'), findsOneWidget);
      expect(
        find.text('Demo mode — messages stay in this session.'),
        findsOneWidget,
      );
    });

    testWidgets('the composer sends through the gateway and appends the row', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway();
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
        setUp: () async {
          serviceLocator.registerLazySingleton<DiscussionGateway>(
            () => gateway,
          );
        },
      );

      await tester.enterText(find.byType(TextField), 'Sent through the seam');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(gateway.sendCalls, 1);
      expect(gateway.sentThreadId, 'discussion-1');
      expect(gateway.sentBody, 'Sent through the seam');
      // The persisted row renders and the draft is cleared on success.
      expect(find.text('Sent through the seam'), findsOneWidget);
      final TextField field = tester.widget<TextField>(find.byType(TextField));
      expect(field.controller?.text, isEmpty);
    });

    testWidgets('a failed send shows the error inline and keeps the draft', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        sendResult: const Result<DiscussionPost>.failure(
          AppError(
            code: 'message_send_failed',
            userMessage: 'Unable to send the message. Please try again.',
          ),
        ),
      );
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
        setUp: () async {
          serviceLocator.registerLazySingleton<DiscussionGateway>(
            () => gateway,
          );
        },
      );

      await tester.enterText(find.byType(TextField), 'Keep me for a retry');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(gateway.sendCalls, 1);
      expect(
        find.text('Unable to send the message. Please try again.'),
        findsOneWidget,
      );
      final TextField field = tester.widget<TextField>(find.byType(TextField));
      expect(field.controller?.text, 'Keep me for a retry');
    });

    testWidgets('the composer note is hidden on a configured posture', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
        setUp: () async {
          serviceLocator.registerSingleton<BackendPosture>(
            const BackendPosture(isLocalOnly: false),
          );
        },
      );

      expect(
        find.text('Demo mode — messages stay in this session.'),
        findsNothing,
      );
    });

    testWidgets('the composer stays above the keyboard at compact width', (
      tester,
    ) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 600),
      );
      // Simulate the software keyboard (the device pass 2026-12-04 finding:
      // a `bottomNavigationBar` composer stays under the IME).
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();

      final double keyboardTop = tester.view.physicalSize.height - 300;
      final Finder sendButton = find.ancestor(
        of: find.byIcon(Icons.send),
        matching: find.byType(IconButton),
      );
      expect(sendButton, findsOneWidget);
      expect(tester.getBottomRight(sendButton).dy, lessThan(keyboardTop));
    });

    testWidgets('the citation action renders the demo note', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-1'),
        size: const Size(800, 1600),
      );

      await tester.tap(find.text('View full text'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
    });

    testWidgets('an unknown thread renders the load error', (tester) async {
      await pumpApp(
        tester,
        home: const DiscussionThreadScreen(threadId: 'discussion-missing'),
        size: const Size(800, 1600),
      );

      expect(find.text('This discussion could not be loaded.'), findsOneWidget);
    });
  });
}
