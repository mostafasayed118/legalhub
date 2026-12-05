import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';

import '../domain/discussion.dart';
import '../domain/discussion_gateway.dart';
import '../domain/discussion_realtime_event.dart';

/// Development-only implementation of the Matter Discussion surface.
///
/// Serves the three synthetic threads and the transcript from the Stitch
/// design (`098547` light / `9ee26dc2` dark) on every call — no backend, no
/// storage, no realtime. All names, matter references, filings and quoted
/// text are demo copy (R1: nothing here may read as a real case
/// communication). The demo reader is "You" on the design's second post; the
/// localized label is applied at render time from [DiscussionPost.isOwnPost].
///
/// [sendPost] appends to this instance's local map (never shared static
/// state) and [watchPosts] is a never-emitting stream, so the promoted
/// surface's write/live lifecycle works in env-less runs without claiming a
/// provider. A sent row survives for this fake instance's lifetime only.
class FakeDiscussionGateway implements DiscussionGateway {
  static final List<DiscussionThread> _threads =
      List<DiscussionThread>.unmodifiable(<DiscussionThread>[
        DiscussionThread(
          id: 'discussion-1',
          title: 'Regulatory Compliance Audit',
          matterRef: '#2024-082',
          participants: const <String>[
            'Marcus Vance',
            'Elena Rodriguez',
            'David Chen',
            'Priya Nair',
          ],
          preview:
              '@Marcus, can you verify the SEC filing deadlines for the Q3 '
              'report?',
          lastActivityAt: DateTime(2024, 10, 24, 11, 2),
        ),
        DiscussionThread(
          id: 'discussion-2',
          title: 'M&A Intellectual Property',
          matterRef: '#2023-115',
          participants: const <String>[
            'Priya Nair',
            'Marcus Vance',
            'Elena Rodriguez',
          ],
          preview:
              'The due diligence report on the patent portfolio is ready '
              'for review.',
          lastActivityAt: DateTime(2024, 10, 24, 9, 15),
        ),
        DiscussionThread(
          id: 'discussion-3',
          title: 'Labor Law Litigation',
          matterRef: '#2024-004',
          participants: const <String>[
            'David Chen',
            'Priya Nair',
            'Marcus Vance',
          ],
          preview:
              'Initial discovery phase completed. Scheduling witness '
              'deposition.',
          lastActivityAt: DateTime(2024, 10, 23, 15, 30),
        ),
      ]);

  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async =>
      Success<List<DiscussionThread>>(_threads);

  /// Instance-local posts sent through [sendPost] (keyed by thread). Kept
  /// off the static seed so tests and dev runs never share sent state (the
  /// fake determinism pin).
  final Map<String, List<DiscussionPost>> _sentByThread =
      <String, List<DiscussionPost>>{};
  int _sentSequence = 0;

  /// The design's matter-file corpus the W2 picker lists (deterministic,
  /// generic demo copy — no real file behind any row). Both rows are offered
  /// for every synthetic thread, so the demo picker always has something to
  /// attach; the empty state is a real-wire state the fake never claims.
  static const List<DiscussionAttachment> syntheticMatterFiles =
      <DiscussionAttachment>[
        DiscussionAttachment(
          fileId: 'discussion-file-1',
          fileName: 'SEC_Guidelines_Excerpt.pdf',
          mimeType: 'application/pdf',
          sizeBytes: 245760,
        ),
        DiscussionAttachment(
          fileId: 'discussion-file-2',
          fileName: 'Compliance_Framework_2023.docx',
          mimeType:
              'application/vnd.openxmlformats-officedocument'
              '.wordprocessingml.document',
          sizeBytes: 184320,
        ),
      ];

  DiscussionThread? _threadById(String threadId) {
    for (final DiscussionThread candidate in _threads) {
      if (candidate.id == threadId) {
        return candidate;
      }
    }
    return null;
  }

  @override
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(
    String threadId,
  ) async {
    if (_threadById(threadId) == null) {
      return const Failure<List<DiscussionAttachment>>(
        AppError(
          code: 'discussion_not_found',
          userMessage: 'This discussion is not available.',
        ),
      );
    }
    return const Success<List<DiscussionAttachment>>(syntheticMatterFiles);
  }

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  }) async {
    // W2: a selected picker row becomes the post's single chip. An id the
    // corpus does not know is an honest failure (the real RPC would deny it),
    // never a fabricated attachment.
    final List<DiscussionAttachment> attachments;
    if (attachmentFileId == null) {
      attachments = const <DiscussionAttachment>[];
    } else {
      DiscussionAttachment? selected;
      for (final DiscussionAttachment file in syntheticMatterFiles) {
        if (file.fileId == attachmentFileId) {
          selected = file;
          break;
        }
      }
      if (selected == null) {
        return const Failure<DiscussionPost>(
          AppError(
            code: 'attachment_not_found',
            userMessage: 'This file is not available.',
          ),
        );
      }
      attachments = <DiscussionAttachment>[selected];
    }
    // The demo reader is always "You" (the design's own row): the fake has
    // no backend identity, and the label is what the seeded transcript uses.
    _sentSequence += 1;
    final DiscussionPost post = DiscussionPost(
      id: '$threadId-local-sent-$_sentSequence',
      authorName: 'You',
      isOwnPost: true,
      sentAt: DateTime(2024, 10, 24, 12),
      body: body,
      attachments: attachments,
    );
    _sentByThread.putIfAbsent(threadId, () => <DiscussionPost>[]).add(post);
    return Success<DiscussionPost>(post);
  }

  @override
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  }) async {
    if (_threadById(threadId) == null) {
      return const Failure<Uri>(
        AppError(
          code: 'discussion_not_found',
          userMessage: 'This discussion is not available.',
        ),
      );
    }
    for (final DiscussionAttachment file in syntheticMatterFiles) {
      if (file.fileId == fileId) {
        return Success<Uri>(
          Uri.parse('https://example.com/matter-files/$fileId?token=demo'),
        );
      }
    }
    return const Failure<Uri>(
      AppError(
        code: 'attachment_not_found',
        userMessage: 'This file is not available.',
      ),
    );
  }

  @override
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId) =>
      const Stream<DiscussionRealtimeEvent>.empty();

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async {
    final DiscussionThread? thread = _threadById(threadId);
    if (thread == null) {
      return const Failure<DiscussionThreadDetail>(
        AppError(
          code: 'discussion_not_found',
          userMessage: 'This discussion is not available.',
        ),
      );
    }
    return Success<DiscussionThreadDetail>(
      DiscussionThreadDetail(
        thread: thread,
        posts: <DiscussionPost>[
          ..._postsFor(thread),
          ...?_sentByThread[threadId],
        ],
      ),
    );
  }

  List<DiscussionPost> _postsFor(DiscussionThread thread) {
    if (thread.id == 'discussion-1') {
      return <DiscussionPost>[
        DiscussionPost(
          id: 'discussion-1-post-1',
          authorName: 'Marcus Vance',
          sentAt: DateTime(2024, 10, 24, 10, 42),
          body:
              "Good morning team. I've finished the preliminary review of "
              'the SEC guidelines. @Elena, could you double-check the '
              'disclosure requirements mentioned in Exhibit_A_v2.pdf?',
          attachments: const <DiscussionAttachment>[
            DiscussionAttachment(fileName: 'Exhibit_A_v2.pdf'),
          ],
        ),
        DiscussionPost(
          id: 'discussion-1-post-2',
          authorName: 'You',
          isOwnPost: true,
          sentAt: DateTime(2024, 10, 24, 10, 45),
          body:
              "On it, Marcus. I'll cross-reference it with the 2023 "
              'Compliance Framework and update the task list if any '
              'discrepancies arise.',
          citation: const DiscussionCitation(
            label: 'SEC Rule 14a-8',
            source: 'Regulatory Filing Library',
            quote:
                'Shareholder proposals must be submitted no later than 120 '
                "calendar days before the date of the company's proxy "
                'statement...',
          ),
        ),
        DiscussionPost(
          id: 'discussion-1-post-3',
          authorName: 'Elena Rodriguez',
          sentAt: DateTime(2024, 10, 24, 11, 2),
          body:
              'The 120-day window seems tight for our current audit '
              'schedule. We should flag this in the next '
              '#Discussions/Strategy meeting.',
          flagged: true,
        ),
      ];
    }
    // Threads 2 and 3 render their list preview as the single deterministic
    // transcript row; the fake has no further synthetic history for them.
    return <DiscussionPost>[
      DiscussionPost(
        id: '${thread.id}-post-1',
        authorName: thread.participants.first,
        sentAt: thread.lastActivityAt,
        body: thread.preview,
      ),
    ];
  }
}
