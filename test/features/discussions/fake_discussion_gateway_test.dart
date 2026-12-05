import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/discussions/data/fake_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';

void main() {
  group('FakeDiscussionGateway (W2 attachments)', () {
    test('fetchAttachments serves the deterministic matter corpus', () async {
      final FakeDiscussionGateway gateway = FakeDiscussionGateway();

      final Result<List<DiscussionAttachment>> result = await gateway
          .fetchAttachments('discussion-1');

      expect(result, isA<Success<List<DiscussionAttachment>>>());
      final List<DiscussionAttachment> files =
          (result as Success<List<DiscussionAttachment>>).value;
      expect(files, FakeDiscussionGateway.syntheticMatterFiles);
      expect(files, hasLength(2));
      expect(
        files.every((DiscussionAttachment file) => file.fileId != null),
        isTrue,
      );
    });

    test('fetchAttachments reports an unknown thread as not found', () async {
      final FakeDiscussionGateway gateway = FakeDiscussionGateway();

      final Result<List<DiscussionAttachment>> result = await gateway
          .fetchAttachments('discussion-missing');

      expect(result, isA<Failure<List<DiscussionAttachment>>>());
      expect(
        (result as Failure<List<DiscussionAttachment>>).error.code,
        'discussion_not_found',
      );
    });

    test(
      'sendPost links the selected corpus file to the appended post',
      () async {
        final FakeDiscussionGateway gateway = FakeDiscussionGateway();

        final Result<DiscussionPost> result = await gateway.sendPost(
          'discussion-1',
          'Sent with a file',
          attachmentFileId: 'discussion-file-1',
        );

        expect(result, isA<Success<DiscussionPost>>());
        final DiscussionPost post = (result as Success<DiscussionPost>).value;
        expect(post.attachments, hasLength(1));
        expect(post.attachments.single.fileId, 'discussion-file-1');
        expect(post.attachments.single.fileName, 'SEC_Guidelines_Excerpt.pdf');

        final Result<DiscussionThreadDetail> detail = await gateway.fetchThread(
          'discussion-1',
        );
        final DiscussionThreadDetail transcript =
            (detail as Success<DiscussionThreadDetail>).value;
        expect(transcript.posts.last.id, post.id);
        expect(
          transcript.posts.last.attachments.single.fileId,
          post.attachments.single.fileId,
        );
      },
    );

    test('sendPost rejects an id outside the corpus', () async {
      final FakeDiscussionGateway gateway = FakeDiscussionGateway();

      final Result<DiscussionPost> result = await gateway.sendPost(
        'discussion-1',
        'Bad file',
        attachmentFileId: 'not-a-file',
      );

      expect(result, isA<Failure<DiscussionPost>>());
      expect(
        (result as Failure<DiscussionPost>).error.code,
        'attachment_not_found',
      );
    });

    test('attachmentDownloadUrl is deterministic and id-gated', () async {
      final FakeDiscussionGateway gateway = FakeDiscussionGateway();

      final Result<Uri> known = await gateway.attachmentDownloadUrl(
        threadId: 'discussion-1',
        fileId: 'discussion-file-2',
      );
      expect(
        (known as Success<Uri>).value.toString(),
        'https://example.com/matter-files/discussion-file-2?token=demo',
      );

      final Result<Uri> unknown = await gateway.attachmentDownloadUrl(
        threadId: 'discussion-1',
        fileId: 'not-a-file',
      );
      expect(unknown, isA<Failure<Uri>>());
      expect((unknown as Failure<Uri>).error.code, 'attachment_not_found');
    });

    test('the 2026-12-03 seed chip carries no file id', () async {
      final FakeDiscussionGateway gateway = FakeDiscussionGateway();

      final Result<DiscussionThreadDetail> detail = await gateway.fetchThread(
        'discussion-1',
      );

      final DiscussionThreadDetail transcript =
          (detail as Success<DiscussionThreadDetail>).value;
      final DiscussionAttachment seedChip =
          transcript.posts.first.attachments.single;
      expect(seedChip.fileName, 'Exhibit_A_v2.pdf');
      expect(seedChip.fileId, isNull);
    });
  });
}
