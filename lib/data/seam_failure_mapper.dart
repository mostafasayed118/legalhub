import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/app_message_key.dart';

/// The per-kind copy for one provider seam's failure mapping.
typedef FailureCopy = ({
  String code,
  String userMessage,
  AppErrorKind kind,
  AppMessageKey? messageKey,
});

/// The one [AppError] construction path for provider-gateway failure mappings
/// (audit Fix 3).
///
/// Each gateway supplies only its domain table (and a fallback for an
/// unmapped kind); the lookup, fallback and error shape live here instead of
/// five copy-pasted switches. The auth gateway stays separate by design: its
/// mapper returns `AuthFailure`, not `AppError` (ADR-0012).
AppError appErrorFor<TKind>(
  TKind kind,
  Map<TKind, FailureCopy> copies, {
  required FailureCopy fallback,
  String? technicalMessage,
}) {
  final FailureCopy copy = copies[kind] ?? fallback;
  return AppError(
    code: copy.code,
    userMessage: copy.userMessage,
    messageKey: copy.messageKey,
    kind: copy.kind,
    technicalMessage: technicalMessage,
  );
}
