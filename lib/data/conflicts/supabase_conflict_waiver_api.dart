/// Provider-neutral conflict-waiver RPC seam (LH-AUD-004 first slice).
///
/// The seam is the only surface `SupabaseConflictWaiverGateway` talks to:
/// typed parameters in, plain map rows out, and typed
/// [SupabaseConflictWaiverException]s on failure. Provider exceptions never
/// cross this boundary. Backed by the migration-38 RPCs
/// (`list_conflict_waivers`, `create_conflict_waiver`,
/// `decide_conflict_waiver`); the migration is repo-side only until the
/// owner applies it.
library;

/// Fixed user-facing failure text for the waiver seam.
const String conflictWaiverRequestFailedMessage =
    'Conflict waiver request failed.';

/// Typed reasons a waiver RPC call can fail.
enum SupabaseConflictWaiverFailureKind {
  /// The caller is not allowed server-side (`permission denied`).
  denied,

  /// The provider is unavailable or rate-limited.
  providerUnavailable,

  /// An unspecified failure.
  unknown,
}

/// A typed failure crossing the [SupabaseConflictWaiverApi] seam.
class SupabaseConflictWaiverException implements Exception {
  const SupabaseConflictWaiverException({
    required this.kind,
    required this.message,
  });

  final SupabaseConflictWaiverFailureKind kind;
  final String message;

  @override
  String toString() =>
      'SupabaseConflictWaiverException(${kind.name}): $message';
}

/// Conflict-waiver RPC surface backed by the Supabase PostgREST client.
abstract interface class SupabaseConflictWaiverApi {
  /// One `list_conflict_waivers` page for [organizationId] (org-scoped,
  /// participant-gated server-side): `id`, `organization_id`,
  /// `entity_name`, `reference`, `practice_area`, `justification`,
  /// `urgent`, `status`, `requested_by`, `created_at`, `decided_at`.
  Future<List<Map<String, dynamic>>> listWaivers({
    required String organizationId,
    int limit = 200,
    int offset = 0,
  });

  /// `create_conflict_waiver(...)`: inserts a waiver-request row in the
  /// caller's organization and returns it as a one-row list.
  Future<List<Map<String, dynamic>>> createWaiver({
    required String organizationId,
    required String entityName,
    required String reference,
    required String practiceArea,
    required String justification,
    required bool urgent,
  });

  /// `decide_conflict_waiver(p_id, p_approve)` — partner-only server-side;
  /// returns the decided row, or an empty list when no visible row matched.
  Future<List<Map<String, dynamic>>> decideWaiver({
    required String waiverId,
    required bool approve,
  });
}
