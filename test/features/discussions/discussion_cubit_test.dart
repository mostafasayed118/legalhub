import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/discussions/data/fake_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion_realtime_event.dart';
import 'package:legalhub/features/discussions/presentation/discussion_cubit.dart';

void main() {
  group('DiscussionCubit', () {
    test('load exposes the three design threads', () async {
      final DiscussionCubit cubit = DiscussionCubit(FakeDiscussionGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.threads, isA<ViewSuccess<List<DiscussionThread>>>());
      final List<DiscussionThread> threads =
          (cubit.state.threads as ViewSuccess<List<DiscussionThread>>).data;
      expect(threads, hasLength(3));
      expect(threads.first.title, 'Regulatory Compliance Audit');
      expect(threads.first.matterRef, '#2024-082');
      expect(threads.first.participantCount, 4);
      expect(threads.last.matterRef, '#2024-004');
    });

    test('a gateway failure yields ViewError', () async {
      final DiscussionCubit cubit = DiscussionCubit(_FailingGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.threads, isA<ViewError<List<DiscussionThread>>>());
    });
  });
}

class _FailingGateway implements DiscussionGateway {
  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async =>
      const Failure<List<DiscussionThread>>(
        AppError(
          code: 'discussions_unavailable',
          userMessage: 'The discussion list is unavailable.',
        ),
      );

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async =>
      const Failure<DiscussionThreadDetail>(
        AppError(
          code: 'discussion_not_found',
          userMessage: 'This discussion is not available.',
        ),
      );

  @override
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(
    String threadId,
  ) async => const Failure<List<DiscussionAttachment>>(
    AppError(
      code: 'discussions_unavailable',
      userMessage: 'The discussion is unavailable.',
    ),
  );

  @override
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  }) async => const Failure<Uri>(
    AppError(
      code: 'discussions_unavailable',
      userMessage: 'The discussion is unavailable.',
    ),
  );

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  }) async => const Failure<DiscussionPost>(
    AppError(
      code: 'discussions_unavailable',
      userMessage: 'The discussion is unavailable.',
    ),
  );

  @override
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId) =>
      const Stream<DiscussionRealtimeEvent>.empty();
}
