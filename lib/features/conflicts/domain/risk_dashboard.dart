/// Demo domain for the Stitch "Risk Dashboard Overview" (W1 of the Phase 10
/// gap plan): the risk KPIs, the practice-area volatility, the waiver
/// pipeline, the priority alerts and the recent case documents.
library;

class RiskDashboardKpis {
  const RiskDashboardKpis({
    required this.activeWaivers,
    required this.pendingReviews,
    required this.directConflicts,
  });

  final int activeWaivers;
  final int pendingReviews;
  final int directConflicts;
}

class RiskDistribution {
  const RiskDistribution({
    required this.area,
    required this.volatilityPercent,
    required this.band,
  });

  final String area;
  final int volatilityPercent;
  final String band;
}

enum PipelineStage { drafting, legalReview, signature, filed }

class PipelineEntry {
  const PipelineEntry({required this.stage, required this.count});

  final PipelineStage stage;
  final int count;
}

enum RiskAlertKind { critical, advisory, update }

class RiskAlert {
  const RiskAlert({
    required this.kind,
    required this.when,
    required this.title,
    required this.body,
  });

  final RiskAlertKind kind;
  final String when;
  final String title;
  final String body;
}

class RiskDocument {
  const RiskDocument({required this.name, required this.meta});

  final String name;
  final String meta;
}

class RiskDashboard {
  const RiskDashboard({
    required this.kpis,
    required this.distribution,
    required this.pipeline,
    required this.alerts,
    required this.documents,
  });

  final RiskDashboardKpis kpis;
  final List<RiskDistribution> distribution;
  final List<PipelineEntry> pipeline;
  final List<RiskAlert> alerts;
  final List<RiskDocument> documents;
}

abstract interface class RiskDashboardGateway {
  Future<RiskDashboard> load();
}
