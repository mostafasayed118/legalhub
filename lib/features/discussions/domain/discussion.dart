import 'package:equatable/equatable.dart';

/// Domain for the Stitch "Matter Discussion" surface (Phase 10 §2.2
/// promotion, 2026-12-03; promoted onto the messaging seam in W1,
/// 2026-12-04).
///
/// The shape carries the design's discussion fields — a matter reference, a
/// last-message preview, attachments, a cited authority and a review flag.
/// On the real path it is a projection over the frozen
/// `MessageThread`/`Message` contracts (D-MSG1/D-LT1), which deliberately
/// exclude those fields: `SupabaseDiscussionGateway` maps preview to empty
/// and attachments/citation/flag to their empty defaults, and the
/// presentation hides them. The fake gateway serves the design's synthetic
/// corpus for env-less runs and tests.
class DiscussionThread extends Equatable {
  const DiscussionThread({
    required this.id,
    required this.title,
    required this.matterRef,
    required this.participants,
    required this.preview,
    required this.lastActivityAt,
  });

  final String id;

  /// Synthetic demo title (R1: never a real case or communication).
  final String title;

  /// The matter reference as the design renders it (`#2024-082`).
  final String matterRef;

  /// Demo roster names; the detail header derives its participant count and
  /// avatar stack from this list only.
  final List<String> participants;

  /// Last-message excerpt for the list card. Empty when the wire carries
  /// none (the real messaging path has no preview); the list hides it then.
  /// Independent of the detail's post list.
  final String preview;

  final DateTime lastActivityAt;

  int get participantCount => participants.length;

  @override
  List<Object?> get props => <Object?>[
    id,
    title,
    matterRef,
    participants,
    preview,
    lastActivityAt,
  ];
}

class DiscussionPost extends Equatable {
  const DiscussionPost({
    required this.id,
    required this.authorName,
    required this.sentAt,
    required this.body,
    this.isOwnPost = false,
    this.attachments = const <DiscussionAttachment>[],
    this.citation,
    this.flagged = false,
  });

  final String id;

  /// The author's stored display name. Ignored at render time when
  /// [isOwnPost] is true (the reader's own label is localized there).
  final String authorName;

  /// True for the reader's own rows; the schema has no identity claim.
  final bool isOwnPost;

  final DateTime sentAt;
  final String body;
  final List<DiscussionAttachment> attachments;
  final DiscussionCitation? citation;

  /// Renders the design's "Flagged for review" chip.
  final bool flagged;

  @override
  List<Object?> get props => <Object?>[
    id,
    authorName,
    isOwnPost,
    sentAt,
    body,
    attachments,
    citation,
    flagged,
  ];
}

class DiscussionAttachment extends Equatable {
  const DiscussionAttachment({
    this.fileId,
    required this.fileName,
    this.mimeType,
    this.sizeBytes,
  });

  /// The `public.files` row id when this chip links a real matter file (W2,
  /// 2026-12-05). Null only for the 2026-12-03 synthetic seed, whose chip
  /// has no object behind it — tapping it keeps the honest demo snackbar
  /// instead of minting a URL that cannot exist.
  final String? fileId;

  final String fileName;

  /// The file's declared mime type, when known (W2); null on the seed.
  final String? mimeType;

  /// The file's size in bytes, when known (W2); null on the seed.
  final int? sizeBytes;

  @override
  List<Object?> get props => <Object?>[fileId, fileName, mimeType, sizeBytes];
}

/// A cited authority rendered as the design's inline quotation card.
class DiscussionCitation extends Equatable {
  const DiscussionCitation({
    required this.label,
    required this.source,
    required this.quote,
  });

  /// The authority's own name (e.g. `SEC Rule 14a-8`) — a reference string,
  /// never translated.
  final String label;

  /// The demo resource the authority was drawn from.
  final String source;

  /// The quoted passage, rendered verbatim.
  final String quote;

  @override
  List<Object?> get props => <Object?>[label, source, quote];
}

class DiscussionThreadDetail extends Equatable {
  const DiscussionThreadDetail({required this.thread, required this.posts});

  final DiscussionThread thread;
  final List<DiscussionPost> posts;

  @override
  List<Object?> get props => <Object?>[thread, posts];
}
