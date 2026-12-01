/// Demo domain for the Stitch "Conflict Analytics Report" (W1 of the Phase 10
/// gap plan): the Q3 clearance KPIs, the practice-area risk shares and the
/// recent flagged entities.
library;

enum FlaggedRisk { critical, elevated, standard }

enum FlaggedStatus { waiverPending, underReview, cleared }

class AnalyticsKpis {
  const AnalyticsKpis({
    required this.criticalConflicts,
    required this.criticalDelta,
    required this.pendingClearance,
    required this.clearedMatters,
    required this.clearedDeltaPercent,
  });

  final int criticalConflicts;
  final int criticalDelta;
  final int pendingClearance;
  final int clearedMatters;
  final int clearedDeltaPercent;
}

class PracticeAreaShare {
  const PracticeAreaShare({required this.label, required this.percent});

  final String label;
  final int percent;
}

class FlaggedEntity {
  const FlaggedEntity({
    required this.id,
    required this.name,
    required this.partner,
    required this.risk,
    required this.status,
  });

  final String id;
  final String name;
  final String partner;
  final FlaggedRisk risk;
  final FlaggedStatus status;
}

class ConflictAnalytics {
  const ConflictAnalytics({
    required this.kpis,
    required this.shares,
    required this.flagged,
  });

  final AnalyticsKpis kpis;
  final List<PracticeAreaShare> shares;
  final List<FlaggedEntity> flagged;
}

abstract interface class ConflictAnalyticsGateway {
  Future<ConflictAnalytics> load();
}
