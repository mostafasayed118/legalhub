import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/data/seam_failure_mapper.dart';
import 'package:legalhub/features/matters/domain/matter_write_gateway.dart';
import 'supabase_matter_write_api.dart';

/// [MatterWriteGateway] backed by the Supabase provider via
/// [SupabaseMatterWriteApi].
///
/// Domain mapping happens here (the contract §5 pattern, same as
/// [SupabaseMessageGateway]): the persisted matter id from the seam becomes
/// a [CreatedMatter] VO, and typed [SupabaseMatterWriteException]s become
/// [AppError]s with the C-D2 codes (denied / owner-forbidden /
/// assignee-invalid / validation / unavailable / failed). The client never
/// derives authorization — the org id is a routing hint (D-08) and the
/// server re-derives every gate in-function (F-11).
class SupabaseMatterWriteGateway implements MatterWriteGateway {
  SupabaseMatterWriteGateway(this._api);

  final SupabaseMatterWriteApi _api;

  @override
  Future<Result<CreatedMatter>> createMatter(
    CreateMatterRequest request,
  ) async {
    try {
      final String id = await _api.createMatter(
        organizationId: request.organizationId,
        title: request.title,
        practiceArea: request.practiceArea.name,
        assignedClientId: request.assignedClientId,
        assignedAttorneyId: request.assignedAttorneyId,
      );
      // The RPC returns only the persisted id; the VO carries the trimmed
      // intent the client sent — never a fabricated timestamp or title.
      return Result<CreatedMatter>.success(
        CreatedMatter(
          id: id,
          title: request.title.trim(),
          practiceArea: request.practiceArea,
        ),
      );
    } on SupabaseMatterWriteException catch (e) {
      return Result<CreatedMatter>.failure(_mapFailure(e));
    }
  }

  /// Maps a provider failure to a redaction-safe [AppError] with the C-D2
  /// code. The technical message is the provider's own (denial/refusal
  /// text) — the title never crosses into errors.
  static const Map<SupabaseMatterWriteFailureKind, FailureCopy>
  _failureCopies = <SupabaseMatterWriteFailureKind, FailureCopy>{
    SupabaseMatterWriteFailureKind.denied: (
      code: 'matter_write_denied',
      userMessage:
          'You do not have permission to create matters in this organization.',
      kind: AppErrorKind.denied,
      messageKey: null,
    ),
    SupabaseMatterWriteFailureKind.ownerForbidden: (
      code: 'matter_write_owner_forbidden',
      userMessage: 'The platform owner cannot be assigned to a matter.',
      kind: AppErrorKind.unknown,
      messageKey: null,
    ),
    SupabaseMatterWriteFailureKind.assigneeInvalid: (
      code: 'matter_write_assignee_invalid',
      userMessage:
          'The assigned member is not an active member of this organization.',
      kind: AppErrorKind.unknown,
      messageKey: null,
    ),
    SupabaseMatterWriteFailureKind.validation: (
      code: 'matter_write_validation',
      userMessage: 'A matter title is required.',
      kind: AppErrorKind.unknown,
      messageKey: null,
    ),
    SupabaseMatterWriteFailureKind.providerUnavailable: (
      code: 'matter_write_unavailable',
      userMessage:
          'Matter creation is temporarily unavailable. Please try again.',
      kind: AppErrorKind.unavailable,
      messageKey: null,
    ),
    SupabaseMatterWriteFailureKind.unknown: (
      code: 'matter_write_failed',
      userMessage: 'Unable to create the matter. Please try again.',
      kind: AppErrorKind.unknown,
      messageKey: null,
    ),
  };

  static const FailureCopy _fallbackCopy = (
    code: 'matter_write_failed',
    userMessage: 'Unable to create the matter. Please try again.',
    kind: AppErrorKind.unknown,
    messageKey: null,
  );

  AppError _mapFailure(SupabaseMatterWriteException e) => appErrorFor(
    e.kind,
    _failureCopies,
    fallback: _fallbackCopy,
    technicalMessage: e.message,
  );
}
