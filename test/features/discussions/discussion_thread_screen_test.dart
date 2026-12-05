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
import 'package:legalhub/features/storage/domain/uri_opener.dart';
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
  _StubDiscussionGateway({
    this.sendResult,
    this.attachmentsResult,
    this.attachmentUrlResult,
    DiscussionThreadDetail? detail,
  }) : detail = detail ?? _detail;

  Result<DiscussionPost>? sendResult;
  Result<List<DiscussionAttachment>>? attachmentsResult;
  Result<Uri>? attachmentUrlResult;
  final DiscussionThreadDetail detail;

  int sendCalls = 0;
  String? sentThreadId;
  String? sentBody;
  String? sentAttachmentFileId;
  int attachmentsCalls = 0;
  String? downloadedFileId;

  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async =>
      Result<List<DiscussionThread>>.success(<DiscussionThread>[_thread]);

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async =>
      Result<DiscussionThreadDetail>.success(detail);

  @override
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(
    String threadId,
  ) async {
    attachmentsCalls++;
    return attachmentsResult ??
        Result<List<DiscussionAttachment>>.success(
          const <DiscussionAttachment>[],
        );
  }

  @override
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  }) async {
    downloadedFileId = fileId;
    return attachmentUrlResult ??
        Result<Uri>.success(Uri.parse('https://example.com/$fileId'));
  }

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  }) async {
    sendCalls++;
    sentThreadId = threadId;
    sentBody = body;
    sentAttachmentFileId = attachmentFileId;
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

    testWidgets('the attach picker stages a matter file and send links it', (
      tester,
    ) async {
      const DiscussionAttachment file = DiscussionAttachment(
        fileId: 'file-1',
        fileName: 'Demo retainer scan',
        mimeType: 'application/pdf',
        sizeBytes: 245760,
      );
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        attachmentsResult: const Result<List<DiscussionAttachment>>.success(
          <DiscussionAttachment>[file],
        ),
        sendResult: Result<DiscussionPost>.success(
          DiscussionPost(
            id: 'sent-1',
            authorName: 'You',
            isOwnPost: true,
            sentAt: DateTime(2024, 10, 24, 12),
            body: 'With a file',
            attachments: const <DiscussionAttachment>[file],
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

      await tester.tap(find.byTooltip('Attach a file'));
      await tester.pumpAndSettle();

      expect(find.text('Attach from matter files'), findsOneWidget);
      expect(find.text('Demo retainer scan'), findsOneWidget);
      expect(find.text('240 KB'), findsOneWidget);

      await tester.tap(find.text('Demo retainer scan'));
      await tester.pumpAndSettle();

      // The picked file is staged above the composer (not sent yet).
      expect(find.byTooltip('Remove attachment'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'With a file');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(gateway.sendCalls, 1);
      expect(gateway.sentAttachmentFileId, 'file-1');
      // The pending chip clears on the accepted send; the post's own chip
      // renders the linked file.
      expect(find.byTooltip('Remove attachment'), findsNothing);
      expect(find.text('Demo retainer scan'), findsOneWidget);
    });

    testWidgets('the pending attachment can be removed before sending', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        attachmentsResult: const Result<List<DiscussionAttachment>>.success(
          <DiscussionAttachment>[
            DiscussionAttachment(
              fileId: 'file-1',
              fileName: 'Demo retainer scan',
            ),
          ],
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

      await tester.tap(find.byTooltip('Attach a file'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Demo retainer scan'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Remove attachment'));
      await tester.pumpAndSettle();

      expect(find.byTooltip('Remove attachment'), findsNothing);

      await tester.enterText(find.byType(TextField), 'No file');
      await tester.pump();
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(gateway.sentAttachmentFileId, isNull);
    });

    testWidgets('the attach picker shows the empty matter state', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        attachmentsResult: const Result<List<DiscussionAttachment>>.success(
          <DiscussionAttachment>[],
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

      await tester.tap(find.byTooltip('Attach a file'));
      await tester.pumpAndSettle();

      expect(find.text('No files on this matter yet.'), findsOneWidget);
    });

    testWidgets('the attach picker surfaces a load failure and retries', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        attachmentsResult: const Result<List<DiscussionAttachment>>.failure(
          AppError(
            code: 'attachment_load_failed',
            userMessage: 'Unable to load the matter files. Please try again.',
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

      await tester.tap(find.byTooltip('Attach a file'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load the matter files."), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);

      gateway.attachmentsResult =
          const Result<List<DiscussionAttachment>>.success(
            <DiscussionAttachment>[
              DiscussionAttachment(
                fileId: 'file-1',
                fileName: 'Demo retainer scan',
              ),
            ],
          );
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();

      expect(find.text('Demo retainer scan'), findsOneWidget);
    });

    testWidgets('a linked chip opens the signed URL through UriOpener', (
      tester,
    ) async {
      final _FakeOpener opener = _FakeOpener();
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        detail: DiscussionThreadDetail(
          thread: _thread,
          posts: <DiscussionPost>[
            DiscussionPost(
              id: 'seed-1',
              authorName: 'Marcus Vance',
              sentAt: DateTime(2024, 10, 24, 10),
              body: 'See the attached scan.',
              attachments: const <DiscussionAttachment>[
                DiscussionAttachment(
                  fileId: 'file-1',
                  fileName: 'Demo retainer scan',
                ),
              ],
            ),
          ],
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
          serviceLocator.registerLazySingleton<UriOpener>(() => opener);
        },
      );

      await tester.tap(find.text('Demo retainer scan'));
      await tester.pumpAndSettle();

      expect(gateway.downloadedFileId, 'file-1');
      expect(opener.opened, hasLength(1));
      expect(opener.opened.single.toString(), contains('file-1'));
    });

    testWidgets('a failed chip open shows the localized error', (tester) async {
      final _FakeOpener opener = _FakeOpener();
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        attachmentUrlResult: const Result<Uri>.failure(
          AppError(code: 'attachment_not_found', userMessage: 'Gone.'),
        ),
        detail: DiscussionThreadDetail(
          thread: _thread,
          posts: <DiscussionPost>[
            DiscussionPost(
              id: 'seed-1',
              authorName: 'Marcus Vance',
              sentAt: DateTime(2024, 10, 24, 10),
              body: 'See the attached scan.',
              attachments: const <DiscussionAttachment>[
                DiscussionAttachment(
                  fileId: 'file-1',
                  fileName: 'Demo retainer scan',
                ),
              ],
            ),
          ],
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
          serviceLocator.registerLazySingleton<UriOpener>(() => opener);
        },
      );

      await tester.tap(find.text('Demo retainer scan'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't open this file."), findsOneWidget);
      expect(opener.opened, isEmpty);
    });

    testWidgets('a seeded chip without a file id keeps the demo note', (
      tester,
    ) async {
      final _FakeOpener opener = _FakeOpener();
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        detail: DiscussionThreadDetail(
          thread: _thread,
          posts: <DiscussionPost>[
            DiscussionPost(
              id: 'seed-1',
              authorName: 'Marcus Vance',
              sentAt: DateTime(2024, 10, 24, 10),
              body: 'The old seed chip.',
              attachments: const <DiscussionAttachment>[
                DiscussionAttachment(fileName: 'Exhibit_A_v2.pdf'),
              ],
            ),
          ],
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
          serviceLocator.registerLazySingleton<UriOpener>(() => opener);
        },
      );

      await tester.tap(find.text('Exhibit_A_v2.pdf'));
      await tester.pumpAndSettle();

      expect(
        find.text('Demo only — this action lands with the server slice.'),
        findsOneWidget,
      );
      expect(opener.opened, isEmpty);
      expect(gateway.downloadedFileId, isNull);
    });

    testWidgets('a roster mention in a post renders highlighted', (
      tester,
    ) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        detail: DiscussionThreadDetail(
          thread: _thread,
          posts: <DiscussionPost>[
            DiscussionPost(
              id: 'seed-1',
              authorName: 'Marcus Vance',
              sentAt: DateTime(2024, 10, 24, 10),
              body: 'Ping @Marcus Vance about the filing.',
            ),
          ],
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

      final RichText body = tester
          .widgetList<RichText>(find.byType(RichText))
          .firstWhere(
            (RichText widget) =>
                widget.text.toPlainText() ==
                'Ping @Marcus Vance about the filing.',
          );
      final TextSpan root = body.text as TextSpan;
      final TextSpan mention = _flattenSpans(
        root,
      ).firstWhere((TextSpan span) => span.text == '@Marcus Vance');
      final ColorScheme scheme = Theme.of(
        tester.element(find.byType(DiscussionThreadScreen)),
      ).colorScheme;

      expect(mention.style?.color, scheme.primary);
      expect(mention.style?.fontWeight, FontWeight.w600);
    });

    testWidgets('the tag sheet inserts the picked participant at the cursor', (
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

      await tester.enterText(find.byType(TextField), 'Hello world');
      final TextField field = tester.widget<TextField>(find.byType(TextField));
      field.controller!.selection = const TextSelection.collapsed(offset: 5);
      await tester.pump();

      await tester.tap(find.byTooltip('Tag a participant'));
      await tester.pumpAndSettle();

      expect(find.text('Mention a participant'), findsOneWidget);
      expect(find.text('Elena Rodriguez'), findsOneWidget);

      await tester.tap(find.text('Elena Rodriguez'));
      await tester.pumpAndSettle();

      // Inserted at the caret (offset 5), not appended: the picked name lands
      // between "Hello" and " world", with the trailing space the mention
      // template adds.
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        'Hello@Elena Rodriguez  world',
      );
    });

    testWidgets('the tag sheet shows the empty roster copy', (tester) async {
      final _StubDiscussionGateway gateway = _StubDiscussionGateway(
        detail: DiscussionThreadDetail(
          thread: DiscussionThread(
            id: 'discussion-1',
            title: 'Regulatory Compliance Audit',
            matterRef: '#2024-082',
            participants: const <String>[],
            preview: '',
            lastActivityAt: DateTime(2024, 10, 24, 11),
          ),
          posts: const <DiscussionPost>[],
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

      await tester.tap(find.byTooltip('Tag a participant'));
      await tester.pumpAndSettle();

      expect(find.text('No participants on this thread yet.'), findsOneWidget);
    });
  });
}

class _FakeOpener implements UriOpener {
  final List<Uri> opened = <Uri>[];

  @override
  Future<bool> open(Uri uri) async {
    opened.add(uri);
    return true;
  }
}

/// Depth-first walk over a span tree — `Text.rich` keeps the caller's root span
/// as a child of the style-carrying root, so the mention is one level in.
Iterable<TextSpan> _flattenSpans(InlineSpan span) sync* {
  if (span is! TextSpan) {
    return;
  }
  yield span;
  for (final InlineSpan child in span.children ?? const <InlineSpan>[]) {
    yield* _flattenSpans(child);
  }
}
