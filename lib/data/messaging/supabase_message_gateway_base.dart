part of 'supabase_message_gateway.dart';

/// The gateway's shared Supabase seam fields, split out of the main
/// class so the message group can live in a library-private mixin while
/// reading the exact same instances.
class _SupabaseMessageBase {
  _SupabaseMessageBase(this._api, this._realtimeApi);

  final SupabaseMessageApi _api;
  final SupabaseMessageRealtimeApi _realtimeApi;
}

/// Shared failure-mapper core for the three message-gateway mappers
/// (`_mapFailure`, `_mapSendFailure`, `_mapMessageFailure` — audit
/// 2026-09-27, Q-Q2): the switch shape and the kind mapping are identical,
/// only the code prefix and the user-facing copy differ per scope, so each
/// mapper supplies those and the match-once logic lives here. The technical
/// message is the provider's own — message content never crosses into
/// errors.
AppError _messageFailureFor(
  SupabaseMessageException e, {
  required String codePrefix,
  required String deniedMessage,
  required String unavailableMessage,
  required String failedMessage,
  required AppMessageKey deniedKey,
  required AppMessageKey unavailableKey,
  required AppMessageKey failedKey,
}) {
  return appErrorFor(
    e.kind,
    <SupabaseMessageFailureKind, FailureCopy>{
      SupabaseMessageFailureKind.denied: (
        code: '${codePrefix}_denied',
        userMessage: deniedMessage,
        kind: AppErrorKind.denied,
        messageKey: deniedKey,
      ),
      SupabaseMessageFailureKind.providerUnavailable: (
        code: '${codePrefix}_unavailable',
        userMessage: unavailableMessage,
        kind: AppErrorKind.unavailable,
        messageKey: unavailableKey,
      ),
      SupabaseMessageFailureKind.unknown: (
        code: '${codePrefix}_failed',
        userMessage: failedMessage,
        kind: AppErrorKind.unknown,
        messageKey: failedKey,
      ),
    },
    fallback: (
      code: '${codePrefix}_failed',
      userMessage: failedMessage,
      kind: AppErrorKind.unknown,
      messageKey: failedKey,
    ),
    technicalMessage: e.message,
  );
}
