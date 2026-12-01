/// Demo domain for the Stitch "Conflict Resolution Overview" surface (W1 of
/// the Phase 10 gap plan). The overview is read-only: KPIs, the resolution
/// queue and the recent resolution history.
library;

/// Why a queue item is unresolved.
enum ResolutionPriority {
  needsWaiver,
  investigationRequired,
  ethicalWallPending,
}

/// One row in the resolution queue.
class ConflictResolutionItem {
  const ConflictResolutionItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.priority,
    required this.assignedTo,
    this.deadline,
    this.materiality,
    this.statusNote,
    this.riskLevel,
  });

  final String id;
  final String title;
  final String summary;
  final ResolutionPriority priority;
  final String assignedTo;

  /// The design shows one of deadline / materiality / status + risk per row.
  final String? deadline;
  final String? materiality;
  final String? statusNote;
  final String? riskLevel;
}

/// How a resolved conflict ended.
enum ResolutionHistoryStatus { cleared, wallActive, withdrawn }

/// One recent resolution-history row.
class ResolutionHistoryEntry {
  const ResolutionHistoryEntry({
    required this.title,
    required this.status,
    required this.detail,
  });

  final String title;
  final ResolutionHistoryStatus status;
  final String detail;
}

/// The full overview payload.
class ConflictResolutionOverview {
  const ConflictResolutionOverview({
    required this.highRisk,
    required this.activeInvestigations,
    required this.administrativeClearance,
    required this.queue,
    required this.history,
  });

  final int highRisk;
  final int activeInvestigations;
  final int administrativeClearance;
  final List<ConflictResolutionItem> queue;
  final List<ResolutionHistoryEntry> history;
}

abstract interface class ConflictResolutionGateway {
  Future<ConflictResolutionOverview> load();
}
