import 'discussion.dart';

/// A live-delivery event on one discussion transcript.
///
/// The discussion surface was promoted onto the messaging seam (W1,
/// 2026-12-04): the gateway maps the message channel's events into these
/// discussion-level events, so the presentation layer never imports the
/// messaging contracts. An insert appends the delivered post (deduped by id);
/// a reconnect signals the channel recovered so the cubit re-backfills via
/// the shipped [DiscussionGateway.fetchThread] read — never a second fetch
/// mechanism.
sealed class DiscussionRealtimeEvent {
  const DiscussionRealtimeEvent();
}

/// A delivered post for the subscribed discussion.
class DiscussionLiveInsert extends DiscussionRealtimeEvent {
  const DiscussionLiveInsert(this.post);

  final DiscussionPost post;
}

/// The channel recovered after an error/system message; the consumer should
/// re-backfill via the read path so no delivered row is missed.
class DiscussionLiveReconnected extends DiscussionRealtimeEvent {
  const DiscussionLiveReconnected();
}
