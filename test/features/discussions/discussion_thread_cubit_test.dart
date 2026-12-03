import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/discussions/data/fake_discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/presentation/discussion_thread_cubit.dart';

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

    test('addPost appends a local own row without a gateway write', () async {
      final DiscussionThreadCubit cubit = DiscussionThreadCubit(
        FakeDiscussionGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load('discussion-1');

      final bool appended = cubit.addPost('  Cross-checked the 10-Q.  ');

      expect(appended, isTrue);
      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(detail.posts, hasLength(4));
      expect(detail.posts.last.isOwnPost, isTrue);
      expect(detail.posts.last.body, 'Cross-checked the 10-Q.');
    });

    test('addPost ignores blank bodies and unloaded transcripts', () async {
      final DiscussionThreadCubit unloaded = DiscussionThreadCubit(
        FakeDiscussionGateway(),
      );
      addTearDown(unloaded.close);
      expect(unloaded.addPost('Hello'), isFalse);

      final DiscussionThreadCubit cubit = DiscussionThreadCubit(
        FakeDiscussionGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load('discussion-1');

      expect(cubit.addPost('   '), isFalse);
      final DiscussionThreadDetail detail =
          (cubit.state.view as ViewSuccess<DiscussionThreadDetail>).data;
      expect(detail.posts, hasLength(3));
    });
  });
}
