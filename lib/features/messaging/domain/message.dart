import 'package:equatable/equatable.dart';

/// One matter file linked to a message (W2, 2026-12-05).
///
/// Mirrors BOTH wire shapes with the same keys: the PostgREST read embed
/// (`attachment:files(id, name, mime_type, size_bytes)`) and the audited
/// send RPC's nested `attachment` object. The file row itself is never
/// copied into the message — this is a link (migration 37), so the chip
/// always reflects the file's current name/size.
class MessageAttachment extends Equatable {
  const MessageAttachment({
    required this.fileId,
    required this.fileName,
    required this.mimeType,
    required this.sizeBytes,
  });

  final String fileId;
  final String fileName;
  final String mimeType;
  final int sizeBytes;

  @override
  List<Object?> get props => <Object?>[fileId, fileName, mimeType, sizeBytes];
}

/// A single message row in a thread (sixth §14 un-deferral, realtime slice
/// D-RT5).
///
/// Carries the real read-path surface: a stable id, the author's **stored
/// display name** (D-RT4 — never an identity claim; the demo seed carries
/// generic demo names only), the message body, and the sent timestamp. The
/// `body` field is the **D-MSG1 consummation** — the first content column in
/// the public schema. W2 (2026-12-05) adds the optional [attachment] link to
/// an existing matter file; there is still deliberately **no read-receipt,
/// no edit history, and no author user-id field** anywhere on the type
/// (D-RT3/D-RT4). Messages come from the fake gateway's deterministic
/// per-thread synthetic rows in env-less runs, and bodies are generic demo
/// copy (R1: fake-data honesty — nothing here may read as a real case
/// communication).
class Message extends Equatable {
  const Message({
    required this.id,
    required this.authorDisplayName,
    required this.body,
    required this.sentAt,
    this.attachment,
  });

  final String id;

  /// The author's stored display name — generic demo names only in the
  /// seed/fake (D-RT4); never a real account identity.
  final String authorDisplayName;

  /// The message body — generic demo content in the seed/fake, never real
  /// client or legal data (R1/D-RT4).
  final String body;

  final DateTime sentAt;

  /// The one matter file linked to this message (W2), or null for a plain
  /// message.
  final MessageAttachment? attachment;

  @override
  List<Object?> get props => <Object?>[
    id,
    authorDisplayName,
    body,
    sentAt,
    attachment,
  ];
}
