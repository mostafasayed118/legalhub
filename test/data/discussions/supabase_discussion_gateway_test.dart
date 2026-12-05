import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/data/discussions/supabase_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_realtime_event.dart';
import 'package:legalhub/features/messaging/data/fake_message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message.dart';
import 'package:legalhub/features/messaging/domain/message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message_realtime_event.dart';
import 'package:legalhub/features/messaging/domain/message_thread.dart';
import 'package:legalhub/features/storage/data/fake_storage_gateway.dart';
import 'package:legalhub/features/storage/domain/file_metadata.dart';
import 'package:legalhub/features/storage/domain/storage_gateway.dart';
import 'package:legalhub/shared/demo/demo_corpus.dart';

const AppError _failure = AppError(
  code: 'message_read_failed',
  userMessage: 'Unable to load threads. Please try again.',
);

final Message _liveMessage = Message(
  id: 'msg-live-1',
  authorDisplayName: 'Demo attorney',
  body: 'Demo live row',
  sentAt: DateTime.utc(2026, 8, 7, 10),
);

/// Controllable [MessageGateway] seam: the discussion gateway is a mapper
/// over this contract, so the test drives failures and the live channel
/// directly instead of opening a provider connection.
class _StubMessageGateway implements MessageGateway {
  _StubMessageGateway({
    this.threadsResult,
    this.sendResult,
    this.watchStream = const Stream<MessageRealtimeEvent>.empty(),
  });

  final Result<List<MessageThread>>? threadsResult;
  final Result<Message>? sendResult;
  final Stream<MessageRealtimeEvent> watchStream;

  int fetchThreadsCalls = 0;
  int sendCalls = 0;
  String? sentThreadId;
  String? sentBody;
  String? sentAuthor;
  String? sentAttachmentFileId;

  @override
  Future<Result<List<MessageThread>>> fetchThreads({String? matterId}) async {
    fetchThreadsCalls++;
    return threadsResult ??
        Result<List<MessageThread>>.success(const <MessageThread>[]);
  }

  @override
  Future<Result<List<MessageThread>>> searchThreads(
    String query, {
    int limit = 30,
  }) => fetchThreads();

  @override
  Future<Result<List<Message>>> fetchMessages(String threadId) async =>
      Result<List<Message>>.success(const <Message>[]);

  @override
  Future<Result<Message>> sendMessage(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  }) async {
    sendCalls++;
    sentThreadId = threadId;
    sentBody = body;
    sentAuthor = authorDisplayName;
    sentAttachmentFileId = attachmentFileId;
    return sendResult ??
        Result<Message>.failure(
          const AppError(code: 'unused', userMessage: 'unused'),
        );
  }

  @override
  Stream<MessageRealtimeEvent> watchMessages(String threadId) => watchStream;
}

/// Controllable [StorageGateway] seam for the W2 attachment arm.
class _StubStorageGateway implements StorageGateway {
  _StubStorageGateway({this.filesResult});

  final Result<List<FileMetadata>>? filesResult;

  int fetchCalls = 0;
  String? fetchedMatterId;
  String? urlFileId;

  @override
  Future<Result<List<FileMetadata>>> fetchFiles({String? matterId}) async {
    fetchCalls++;
    fetchedMatterId = matterId;
    return filesResult ??
        Result<List<FileMetadata>>.success(const <FileMetadata>[]);
  }

  @override
  Future<Result<FileMetadata>> uploadFile({
    required String matterId,
    required String name,
    required String mimeType,
    required int sizeBytes,
    required Uint8List bytes,
  }) async => Result<FileMetadata>.failure(
    const AppError(code: 'unused', userMessage: 'unused'),
  );

  @override
  Future<Result<Uri>> createDownloadUrl(
    FileMetadata file, {
    Duration ttl = kSignedUrlTtl,
  }) async {
    urlFileId = file.id;
    return Result<Uri>.success(Uri.parse('https://example.com/${file.id}'));
  }
}

void main() {
  group('SupabaseDiscussionGateway (W1 promotion)', () {
    test('fetchThreads maps the messaging metadata, not a preview', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<List<DiscussionThread>> result = await gateway
          .fetchThreads();

      expect(result, isA<Success<List<DiscussionThread>>>());
      final List<DiscussionThread> threads =
          (result as Success<List<DiscussionThread>>).value;
      expect(threads, hasLength(FakeMessageGateway.syntheticThreads.length));
      final DiscussionThread first = threads.first;
      expect(first.id, 'thread-1');
      expect(first.title, 'Demo matter updates');
      expect(first.matterRef, DemoCorpus.matterTitleAcquisition);
      expect(first.participants, const <String>[
        'Layla Mansour',
        'Demo client',
      ]);
      // D-MSG1: the wire carries no preview, so the mapped thread must be
      // empty rather than a fabricated excerpt.
      expect(first.preview, isEmpty);
    });

    test('fetchThread maps the metadata and its message rows', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<DiscussionThreadDetail> result = await gateway.fetchThread(
        'thread-1',
      );

      expect(result, isA<Success<DiscussionThreadDetail>>());
      final DiscussionThreadDetail detail =
          (result as Success<DiscussionThreadDetail>).value;
      expect(detail.thread.id, 'thread-1');
      expect(detail.posts, hasLength(12));
      final DiscussionPost first = detail.posts.first;
      expect(first.authorName, 'Demo attorney');
      expect(first.body, contains('Demo message 1'));
      // No identity claim on the wire — own-post and the design-only
      // fields stay false/empty rather than fabricated.
      expect(first.isOwnPost, isFalse);
      expect(first.attachments, isEmpty);
      expect(first.citation, isNull);
      expect(first.flagged, isFalse);
    });

    test('fetchThread reports an unknown thread as not found', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<DiscussionThreadDetail> result = await gateway.fetchThread(
        'thread-missing',
      );

      expect(result, isA<Failure<DiscussionThreadDetail>>());
      expect(
        (result as Failure<DiscussionThreadDetail>).error.code,
        'discussion_not_found',
      );
    });

    test('fetchThread passes a messaging read failure through', () async {
      final _StubMessageGateway stub = _StubMessageGateway(
        threadsResult: const Result<List<MessageThread>>.failure(_failure),
      );
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        stub,
        FakeStorageGateway(),
      );

      final Result<DiscussionThreadDetail> result = await gateway.fetchThread(
        'thread-1',
      );

      expect(result, isA<Failure<DiscussionThreadDetail>>());
      expect(
        (result as Failure<DiscussionThreadDetail>).error.code,
        _failure.code,
      );
    });

    test(
      'sendPost delegates to sendMessage and maps the persisted row',
      () async {
        final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
          FakeMessageGateway(),
          FakeStorageGateway(),
        );

        final Result<DiscussionPost> result = await gateway.sendPost(
          'thread-1',
          'Cross-checked the 10-Q.',
          authorDisplayName: 'Demo user',
        );

        expect(result, isA<Success<DiscussionPost>>());
        final DiscussionPost post = (result as Success<DiscussionPost>).value;
        expect(post.authorName, 'Demo user');
        expect(post.body, 'Cross-checked the 10-Q.');
        expect(post.isOwnPost, isFalse);

        // The persisted row is part of the shipped read path too.
        final Result<DiscussionThreadDetail> detail = await gateway.fetchThread(
          'thread-1',
        );
        expect(
          (detail as Success<DiscussionThreadDetail>).value.posts.last.body,
          'Cross-checked the 10-Q.',
        );
      },
    );

    test('sendPost passes a messaging write failure through', () async {
      final _StubMessageGateway stub = _StubMessageGateway(
        sendResult: const Result<Message>.failure(_failure),
      );
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        stub,
        FakeStorageGateway(),
      );

      final Result<DiscussionPost> result = await gateway.sendPost(
        'thread-1',
        'Hello',
      );

      expect(result, isA<Failure<DiscussionPost>>());
      expect((result as Failure<DiscussionPost>).error.code, _failure.code);
      expect(stub.sendCalls, 1);
      expect(stub.sentThreadId, 'thread-1');
    });

    test(
      'watchPosts maps inserts and reconnects to discussion events',
      () async {
        final StreamController<MessageRealtimeEvent> controller =
            StreamController<MessageRealtimeEvent>.broadcast();
        addTearDown(controller.close);
        final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
          _StubMessageGateway(watchStream: controller.stream),
          FakeStorageGateway(),
        );
        final List<DiscussionRealtimeEvent> events =
            <DiscussionRealtimeEvent>[];
        final StreamSubscription<DiscussionRealtimeEvent> subscription = gateway
            .watchPosts('thread-1')
            .listen(events.add);
        addTearDown(subscription.cancel);

        controller.add(MessageLiveInsert(_liveMessage));
        controller.add(const MessageLiveReconnected());
        await Future<void>.delayed(Duration.zero);

        expect(events, hasLength(2));
        expect(events[0], isA<DiscussionLiveInsert>());
        final DiscussionPost post = (events[0] as DiscussionLiveInsert).post;
        expect(post.id, _liveMessage.id);
        expect(post.body, _liveMessage.body);
        expect(post.authorName, _liveMessage.authorDisplayName);
        expect(events[1], isA<DiscussionLiveReconnected>());
      },
    );

    test('fetchAttachments lists the thread matter storage files', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<List<DiscussionAttachment>> result = await gateway
          .fetchAttachments('thread-1');

      expect(result, isA<Success<List<DiscussionAttachment>>>());
      final List<DiscussionAttachment> files =
          (result as Success<List<DiscussionAttachment>>).value;
      // thread-1's matter is matterIds[0]; the fake storage seeds exactly one
      // file there (and others on other matters — the scope pin).
      expect(files, hasLength(1));
      expect(files.single.fileId, 'file-1');
      expect(files.single.fileName, 'Demo retainer scan');
      expect(files.single.mimeType, 'application/pdf');
      expect(files.single.sizeBytes, 245760);
    });

    test('fetchAttachments scopes the read to the thread matter', () async {
      final _StubStorageGateway storage = _StubStorageGateway();
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        storage,
      );

      await gateway.fetchAttachments('thread-1');

      expect(storage.fetchCalls, 1);
      expect(storage.fetchedMatterId, DemoCorpus.matterIds[0]);
    });

    test('fetchAttachments reports an unknown thread as not found', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<List<DiscussionAttachment>> result = await gateway
          .fetchAttachments('thread-missing');

      expect(result, isA<Failure<List<DiscussionAttachment>>>());
      expect(
        (result as Failure<List<DiscussionAttachment>>).error.code,
        'discussion_not_found',
      );
    });

    test(
      'fetchAttachments fails closed for a thread without a matter',
      () async {
        final _StubMessageGateway messages = _StubMessageGateway(
          threadsResult: Result<List<MessageThread>>.success(<MessageThread>[
            MessageThread(
              id: 'thread-1',
              title: 'Demo thread',
              matterRef: 'Demo matter',
              participants: const <String>[],
              lastActivityAt: DateTime.utc(2026, 7, 28),
              messageCount: 0,
            ),
          ]),
        );
        final _StubStorageGateway storage = _StubStorageGateway();
        final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
          messages,
          storage,
        );

        final Result<List<DiscussionAttachment>> result = await gateway
            .fetchAttachments('thread-1');

        expect(result, isA<Failure<List<DiscussionAttachment>>>());
        expect(
          (result as Failure<List<DiscussionAttachment>>).error.code,
          'discussion_attachment_unavailable',
        );
        // A null matter id must never widen the picker to the whole corpus.
        expect(storage.fetchCalls, 0);
      },
    );

    test('fetchAttachments passes a storage read failure through', () async {
      final _StubStorageGateway storage = _StubStorageGateway(
        filesResult: const Result<List<FileMetadata>>.failure(_failure),
      );
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        storage,
      );

      final Result<List<DiscussionAttachment>> result = await gateway
          .fetchAttachments('thread-1');

      expect(result, isA<Failure<List<DiscussionAttachment>>>());
      expect(
        (result as Failure<List<DiscussionAttachment>>).error.code,
        _failure.code,
      );
    });

    test(
      'sendPost passes the attachment id and maps the linked file',
      () async {
        final Message sent = Message(
          id: 'msg-sent-1',
          authorDisplayName: 'Demo user',
          body: 'Cross-checked the 10-Q.',
          sentAt: DateTime.utc(2026, 7, 28),
          attachment: const MessageAttachment(
            fileId: 'file-1',
            fileName: 'Demo retainer scan',
            mimeType: 'application/pdf',
            sizeBytes: 245760,
          ),
        );
        final _StubMessageGateway messages = _StubMessageGateway(
          sendResult: Result<Message>.success(sent),
        );
        final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
          messages,
          FakeStorageGateway(),
        );

        final Result<DiscussionPost> result = await gateway.sendPost(
          'thread-1',
          'Cross-checked the 10-Q.',
          attachmentFileId: 'file-1',
        );

        expect(messages.sentAttachmentFileId, 'file-1');
        final DiscussionPost post = (result as Success<DiscussionPost>).value;
        expect(post.attachments, hasLength(1));
        expect(post.attachments.single.fileId, 'file-1');
        expect(post.attachments.single.fileName, 'Demo retainer scan');
      },
    );

    test('attachmentDownloadUrl mints the URL for a linked file', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<Uri> result = await gateway.attachmentDownloadUrl(
        threadId: 'thread-1',
        fileId: 'file-1',
      );

      expect(result, isA<Success<Uri>>());
      expect(
        (result as Success<Uri>).value.toString(),
        contains('matter-files/file-1'),
      );
    });

    test('attachmentDownloadUrl reports a file outside the matter', () async {
      final SupabaseDiscussionGateway gateway = SupabaseDiscussionGateway(
        FakeMessageGateway(),
        FakeStorageGateway(),
      );

      final Result<Uri> result = await gateway.attachmentDownloadUrl(
        threadId: 'thread-1',
        fileId: 'file-2',
      );

      expect(result, isA<Failure<Uri>>());
      expect((result as Failure<Uri>).error.code, 'attachment_not_found');
    });
  });
}
