/// Demo domain for the Stitch "Advanced Analytics" (W4 of the Phase 10 gap
/// plan): the firm KPIs, the revenue split, the practice distribution and the
/// lead-efficiency board.
library;

enum AnalyticsPeriod { monthly, quarterly }

class AnalyticsRevenue {
  const AnalyticsRevenue({
    required this.growth,
    required this.invoiced,
    required this.retainer,
  });

  final String growth;
  final String invoiced;
  final String retainer;
}

class PracticeShare {
  const PracticeShare({required this.name, required this.percent});

  final String name;
  final int percent;
}

class LeadEfficiency {
  const LeadEfficiency({
    required this.name,
    required this.role,
    required this.score,
  });

  final String name;
  final String role;
  final String score;
}

class AnalyticsOverview {
  const AnalyticsOverview({
    required this.resolutionDays,
    required this.resolutionDelta,
    required this.realization,
    required this.realizationDelta,
    required this.activeMatters,
    required this.activeAreas,
    required this.monthly,
    required this.quarterly,
    required this.practiceShares,
    required this.leads,
  });

  final int resolutionDays;
  final String resolutionDelta;
  final String realization;
  final String realizationDelta;
  final int activeMatters;
  final int activeAreas;
  final AnalyticsRevenue monthly;
  final AnalyticsRevenue quarterly;
  final List<PracticeShare> practiceShares;
  final List<LeadEfficiency> leads;

  AnalyticsRevenue revenueFor(AnalyticsPeriod period) =>
      period == AnalyticsPeriod.monthly ? monthly : quarterly;
}

abstract interface class AdvancedAnalyticsGateway {
  Future<AnalyticsOverview> load();
}
