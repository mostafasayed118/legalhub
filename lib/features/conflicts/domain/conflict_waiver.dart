/// A conflict-of-interest waiver and its lifecycle status.
///
/// Demo-only surface for the Stitch waiver screens
/// (`docs/redesign/PHASE10_CANVAS_AND_GAP_PLAN_2026-12-01.md`, W1). The
/// domain mirrors the design's three statuses; the fake gateway is the
/// product posture until a server surface exists.
enum WaiverStatus { approved, underReview, actionRequired }

/// One active waiver row: the entity, its referral reference and practice
/// area, when it was submitted, and the current status. The optional fields
/// carry the review-detail content the Stitch screen shows; they are null
/// for rows created through the request form until a server slice fills them.
class ConflictWaiver {
  const ConflictWaiver({
    required this.id,
    required this.entityName,
    required this.reference,
    required this.practiceArea,
    required this.submittedAt,
    required this.status,
    this.lastActionAt,
    this.clientId,
    this.industry,
    this.jurisdiction,
    this.requestId,
    this.submittedBy,
    this.justification,
    this.adverseMatter,
    this.adverseSummary,
    this.safeguardTitle,
    this.safeguardSummary,
    this.documents = const <ConflictWaiverDocument>[],
    this.history = const <ConflictWaiverHistoryEntry>[],
  });

  final String id;
  final String entityName;

  /// The firm's referral id, e.g. `VLG-2023-045`.
  final String reference;
  final String practiceArea;
  final DateTime submittedAt;

  /// The lifecycle status.
  final WaiverStatus status;

  /// Set when the waiver is in [WaiverStatus.actionRequired]; the design
  /// shows the last action date on that row instead of the submitted date.
  final DateTime? lastActionAt;
  final String? clientId;
  final String? industry;
  final String? jurisdiction;
  final String? requestId;
  final String? submittedBy;
  final String? justification;
  final String? adverseMatter;
  final String? adverseSummary;
  final String? safeguardTitle;
  final String? safeguardSummary;
  final List<ConflictWaiverDocument> documents;
  final List<ConflictWaiverHistoryEntry> history;

  /// A copy with the decided status and the action timestamp.
  ConflictWaiver withStatus(WaiverStatus next, {DateTime? at}) {
    return ConflictWaiver(
      id: id,
      entityName: entityName,
      reference: reference,
      practiceArea: practiceArea,
      submittedAt: submittedAt,
      status: next,
      lastActionAt: at ?? lastActionAt,
      clientId: clientId,
      industry: industry,
      jurisdiction: jurisdiction,
      requestId: requestId,
      submittedBy: submittedBy,
      justification: justification,
      adverseMatter: adverseMatter,
      adverseSummary: adverseSummary,
      safeguardTitle: safeguardTitle,
      safeguardSummary: safeguardSummary,
      documents: documents,
      history: history,
    );
  }
}

/// One attached file on the review screen.
class ConflictWaiverDocument {
  const ConflictWaiverDocument({required this.name, required this.meta});

  final String name;
  final String meta;
}

/// One row of the approval history.
class ConflictWaiverHistoryEntry {
  const ConflictWaiverHistoryEntry({
    required this.label,
    required this.detail,
    required this.done,
  });

  final String label;
  final String detail;
  final bool done;
}

/// Read/write seam for the waiver surfaces. [list] returns the full active
/// list; [find] resolves one review row; [request] appends a submitted
/// waiver; [decide] applies an approval decision (demo-only until a server
/// surface exists).
abstract interface class ConflictWaiverGateway {
  Future<List<ConflictWaiver>> list();

  Future<ConflictWaiver?> find(String id);

  Future<ConflictWaiver> request(ConflictWaiverDraft draft);

  Future<ConflictWaiver?> decide(String id, {required bool approve});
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
