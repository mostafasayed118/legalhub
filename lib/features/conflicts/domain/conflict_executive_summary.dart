/// Demo domain for the Stitch "Conflict Analytics Report: Executive Summary"
/// (W1 of the Phase 10 gap plan): the quarterly KPIs, the practice-area risk
/// scores and the global conflict density. The narrative and quote are
/// presentation copy (l10n), not data.
library;

enum SummaryRisk { high, elevated, moderate, low }

class ExecutiveSummaryKpis {
  const ExecutiveSummaryKpis({
    required this.totalChecked,
    required this.checkedDeltaPercent,
    required this.averageRiskScore,
    required this.waiverApprovalRate,
    required this.waiverDeltaPercent,
  });

  final int totalChecked;
  final double checkedDeltaPercent;
  final int averageRiskScore;
  final double waiverApprovalRate;
  final double waiverDeltaPercent;
}

class SummaryAreaRisk {
  const SummaryAreaRisk({
    required this.label,
    required this.score,
    required this.risk,
  });

  final String label;
  final int score;
  final SummaryRisk risk;
}

class DensityEntry {
  const DensityEntry({required this.region, required this.count});

  final String region;
  final int count;
}

class ConflictExecutiveSummary {
  const ConflictExecutiveSummary({
    required this.kpis,
    required this.areas,
    required this.density,
  });

  final ExecutiveSummaryKpis kpis;
  final List<SummaryAreaRisk> areas;
  final List<DensityEntry> density;
}

abstract interface class ConflictExecutiveSummaryGateway {
  Future<ConflictExecutiveSummary> load();
}
