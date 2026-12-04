import 'dart:async';

import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/discussions/domain/discussion.dart';
import 'package:legalhub/features/discussions/domain/discussion_gateway.dart';
import 'package:legalhub/features/discussions/domain/discussion_realtime_event.dart';
import 'package:legalhub/features/messaging/domain/message.dart';
import 'package:legalhub/features/messaging/domain/message_gateway.dart';
import 'package:legalhub/features/messaging/domain/message_realtime_event.dart';
import 'package:legalhub/features/messaging/domain/message_thread.dart';

/// [DiscussionGateway] backed by the **shipped messaging seam** (W1,
/// 2026-12-04).
///
/// The discussion surface is a presentation projection over
/// `message_threads` / `messages`: this adapter maps the messaging domain
/// onto [DiscussionThread]/[DiscussionPost] and delegates the write and live
/// paths to [MessageGateway.sendMessage] / [MessageGateway.watchMessages], so
/// there is exactly one provider client, one RLS gate and one realtime
/// channel implementation. The design-only fields the wire does not carry
/// (`preview`, `attachments`, `citation`, `flagged`) map to empty/null/false
/// — never fabricated values.
class SupabaseDiscussionGateway implements DiscussionGateway {
  SupabaseDiscussionGateway(this._messages);

  final MessageGateway _messages;

  @override
  Future<Result<List<DiscussionThread>>> fetchThreads() async {
    final Result<List<MessageThread>> result = await _messages.fetchThreads();
    switch (result) {
      case Success<List<MessageThread>>(value: final threads):
        return Result<List<DiscussionThread>>.success(
          List<DiscussionThread>.unmodifiable(threads.map(_threadFrom)),
        );
      case Failure<List<MessageThread>>(error: final error):
        return Result<List<DiscussionThread>>.failure(error);
    }
  }

  @override
  Future<Result<DiscussionThreadDetail>> fetchThread(String threadId) async {
    final Result<List<MessageThread>> threads = await _messages.fetchThreads();
    final List<MessageThread> candidates;
    switch (threads) {
      case Success<List<MessageThread>>(value: final list):
        candidates = list;
      case Failure<List<MessageThread>>(error: final error):
        return Result<DiscussionThreadDetail>.failure(error);
    }
    MessageThread? thread;
    for (final MessageThread candidate in candidates) {
      if (candidate.id == threadId) {
        thread = candidate;
        break;
      }
    }
    if (thread == null) {
      return const Result<DiscussionThreadDetail>.failure(
        AppError(
          code: 'discussion_not_found',
          userMessage: 'This discussion is not available.',
        ),
      );
    }
    final Result<List<Message>> messages = await _messages.fetchMessages(
      threadId,
    );
    switch (messages) {
      case Success<List<Message>>(value: final rows):
        return Result<DiscussionThreadDetail>.success(
          DiscussionThreadDetail(
            thread: _threadFrom(thread),
            posts: List<DiscussionPost>.unmodifiable(rows.map(_postFrom)),
          ),
        );
      case Failure<List<Message>>(error: final error):
        return Result<DiscussionThreadDetail>.failure(error);
    }
  }

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
  }) async {
    final Result<Message> result = await _messages.sendMessage(
      threadId,
      body,
      authorDisplayName: authorDisplayName,
    );
    switch (result) {
      case Success<Message>(value: final message):
        return Result<DiscussionPost>.success(_postFrom(message));
      case Failure<Message>(error: final error):
        return Result<DiscussionPost>.failure(error);
    }
  }

  @override
  Stream<DiscussionRealtimeEvent> watchPosts(String threadId) {
    return _messages
        .watchMessages(threadId)
        .map(
          (MessageRealtimeEvent event) => switch (event) {
            MessageLiveInsert(message: final Message message) =>
              DiscussionLiveInsert(_postFrom(message)),
            MessageLiveReconnected() => const DiscussionLiveReconnected(),
          },
        );
  }

  /// Maps thread metadata only — the messaging contract carries no preview,
  /// so the design's preview line stays empty (the list hides it).
  DiscussionThread _threadFrom(MessageThread thread) => DiscussionThread(
    id: thread.id,
    title: thread.title,
    matterRef: thread.matterRef,
    participants: thread.participants,
    preview: '',
    lastActivityAt: thread.lastActivityAt,
  );

  /// Maps one message row. The wire has no author user-id, so `isOwnPost`
  /// stays false (the display name is not an identity claim — D-RT4); the
  /// attachment/citation/flag design fields have no columns and keep their
  /// empty defaults.
  DiscussionPost _postFrom(Message message) => DiscussionPost(
    id: message.id,
    authorName: message.authorDisplayName,
    sentAt: message.sentAt,
    body: message.body,
  );
}
