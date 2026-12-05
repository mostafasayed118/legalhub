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
import 'package:legalhub/features/storage/domain/file_metadata.dart';
import 'package:legalhub/features/storage/domain/storage_gateway.dart';

/// [DiscussionGateway] backed by the **shipped messaging seam** (W1,
/// 2026-12-04) plus the storage seam for the W2 attachment arm.
///
/// The discussion surface is a presentation projection over
/// `message_threads` / `messages`: this adapter maps the messaging domain
/// onto [DiscussionThread]/[DiscussionPost] and delegates the write and live
/// paths to [MessageGateway.sendMessage] / [MessageGateway.watchMessages], so
/// there is exactly one provider client, one RLS gate and one realtime
/// channel implementation. Citations and review flags the wire does not
/// carry map to null/false — never fabricated values.
///
/// W2 (2026-12-05): the picker lists the thread matter's existing files
/// through [StorageGateway.fetchFiles] (the same RLS-scoped `files` read the
/// Files tab uses — the discussion never uploads), [sendPost] links one file
/// id through the extended `send_message` RPC, and the chip's URL is minted
/// by [StorageGateway.createDownloadUrl]. The storage path is resolved from
/// the thread's `matterId`; a thread without one fails closed instead of
/// listing the caller's whole file corpus.
class SupabaseDiscussionGateway implements DiscussionGateway {
  SupabaseDiscussionGateway(this._messages, this._storage);

  final MessageGateway _messages;
  final StorageGateway _storage;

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
    final Result<MessageThread> resolved = await _resolveThread(threadId);
    final MessageThread thread;
    switch (resolved) {
      case Success<MessageThread>(value: final MessageThread found):
        thread = found;
      case Failure<MessageThread>(error: final error):
        return Result<DiscussionThreadDetail>.failure(error);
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
  Future<Result<List<DiscussionAttachment>>> fetchAttachments(
    String threadId,
  ) async {
    final Result<String> matter = await _resolveMatterId(threadId);
    switch (matter) {
      case Success<String>(value: final matterId):
        final Result<List<FileMetadata>> files = await _storage.fetchFiles(
          matterId: matterId,
        );
        switch (files) {
          case Success<List<FileMetadata>>(value: final rows):
            return Result<List<DiscussionAttachment>>.success(
              List<DiscussionAttachment>.unmodifiable(
                rows.map(_attachmentFrom),
              ),
            );
          case Failure<List<FileMetadata>>(error: final error):
            return Result<List<DiscussionAttachment>>.failure(error);
        }
      case Failure<String>(error: final error):
        return Result<List<DiscussionAttachment>>.failure(error);
    }
  }

  @override
  Future<Result<DiscussionPost>> sendPost(
    String threadId,
    String body, {
    String? authorDisplayName,
    String? attachmentFileId,
  }) async {
    final Result<Message> result = await _messages.sendMessage(
      threadId,
      body,
      authorDisplayName: authorDisplayName,
      attachmentFileId: attachmentFileId,
    );
    switch (result) {
      case Success<Message>(value: final message):
        return Result<DiscussionPost>.success(_postFrom(message));
      case Failure<Message>(error: final error):
        return Result<DiscussionPost>.failure(error);
    }
  }

  @override
  Future<Result<Uri>> attachmentDownloadUrl({
    required String threadId,
    required String fileId,
  }) async {
    final Result<String> matter = await _resolveMatterId(threadId);
    switch (matter) {
      case Success<String>(value: final matterId):
        final Result<List<FileMetadata>> files = await _storage.fetchFiles(
          matterId: matterId,
        );
        switch (files) {
          case Success<List<FileMetadata>>(value: final rows):
            for (final FileMetadata file in rows) {
              if (file.id == fileId) {
                return _storage.createDownloadUrl(file);
              }
            }
            return const Result<Uri>.failure(
              AppError(
                code: 'attachment_not_found',
                userMessage: 'This file is not available.',
              ),
            );
          case Failure<List<FileMetadata>>(error: final error):
            return Result<Uri>.failure(error);
        }
      case Failure<String>(error: final error):
        return Result<Uri>.failure(error);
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

  /// Resolves one thread from the assignment-scoped thread list. The thread
  /// list is the single metadata read the projection already needs, so a
  /// transcript read and an attachment read resolve the same way.
  Future<Result<MessageThread>> _resolveThread(String threadId) async {
    final Result<List<MessageThread>> threads = await _messages.fetchThreads();
    switch (threads) {
      case Success<List<MessageThread>>(value: final list):
        for (final MessageThread thread in list) {
          if (thread.id == threadId) {
            return Result<MessageThread>.success(thread);
          }
        }
        return const Result<MessageThread>.failure(
          AppError(
            code: 'discussion_not_found',
            userMessage: 'This discussion is not available.',
          ),
        );
      case Failure<List<MessageThread>>(error: final error):
        return Result<MessageThread>.failure(error);
    }
  }

  /// The thread's raw `matter_id`. A Supabase thread always carries one; a
  /// null (a legacy/demo row) fails closed — listing files with a null
  /// matter id would widen the picker to the caller's whole corpus.
  Future<Result<String>> _resolveMatterId(String threadId) async {
    final Result<MessageThread> resolved = await _resolveThread(threadId);
    switch (resolved) {
      case Success<MessageThread>(value: final thread):
        final String? matterId = thread.matterId;
        if (matterId == null) {
          return const Result<String>.failure(
            AppError(
              code: 'discussion_attachment_unavailable',
              userMessage:
                  'File attachments are not available for this discussion.',
            ),
          );
        }
        return Result<String>.success(matterId);
      case Failure<MessageThread>(error: final error):
        return Result<String>.failure(error);
    }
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
  /// citation/review design fields have no columns and keep their empty
  /// defaults. W2 maps the linked file to the single design chip; a linked
  /// file the RLS read did not resolve stays a plain post (no fabricated
  /// chip).
  DiscussionPost _postFrom(Message message) {
    final MessageAttachment? attachment = message.attachment;
    return DiscussionPost(
      id: message.id,
      authorName: message.authorDisplayName,
      sentAt: message.sentAt,
      body: message.body,
      attachments: attachment == null
          ? const <DiscussionAttachment>[]
          : <DiscussionAttachment>[_attachmentFromMessage(attachment)],
    );
  }

  DiscussionAttachment _attachmentFrom(FileMetadata file) =>
      DiscussionAttachment(
        fileId: file.id,
        fileName: file.name,
        mimeType: file.mimeType,
        sizeBytes: file.sizeBytes,
      );

  DiscussionAttachment _attachmentFromMessage(MessageAttachment attachment) =>
      DiscussionAttachment(
        fileId: attachment.fileId,
        fileName: attachment.fileName,
        mimeType: attachment.mimeType,
        sizeBytes: attachment.sizeBytes,
      );
}
