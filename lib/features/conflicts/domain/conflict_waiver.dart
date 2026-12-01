/// A conflict-of-interest waiver and its lifecycle status.
///
/// Demo-only surface for the Stitch "Conflict Waiver Status" screen
/// (`docs/redesign/PHASE10_CANVAS_AND_GAP_PLAN_2026-12-01.md`, W1). The
/// domain mirrors the design's three statuses; the fake gateway is the
/// product posture until a server surface exists.
enum WaiverStatus { approved, underReview, actionRequired }

/// One active waiver row: the entity, its referral reference and practice
/// area, when it was submitted, and the current status.
class ConflictWaiver {
  const ConflictWaiver({
    required this.id,
    required this.entityName,
    required this.reference,
    required this.practiceArea,
    required this.submittedAt,
    required this.status,
    this.lastActionAt,
  });

  final String id;
  final String entityName;

  /// The firm's referral id, e.g. `VLG-2023-045`.
  final String reference;
  final String practiceArea;
  final DateTime submittedAt;

  /// Set when the waiver is in [WaiverStatus.actionRequired]; the design
  /// shows the last action date on that row instead of the submitted date.
  final DateTime? lastActionAt;
  final WaiverStatus status;
}

/// Read/write seam for the waiver surfaces. [list] returns the full active
/// list; [request] appends a submitted waiver (demo-only until a server
/// surface exists).
abstract interface class ConflictWaiverGateway {
  Future<List<ConflictWaiver>> list();

  Future<ConflictWaiver> request(ConflictWaiverDraft draft);
}

/// The submitted form for a new waiver request.
class ConflictWaiverDraft {
  const ConflictWaiverDraft({
    required this.entityName,
    required this.reference,
    required this.practiceArea,
    required this.justification,
    required this.urgent,
  });

  final String entityName;
  final String reference;
  final String practiceArea;
  final String justification;
  final bool urgent;
}
