/// Demo domain for the Stitch "Conflict Resolution Dashboard" (W1 of the
/// Phase 10 gap plan): the executive KPIs, the priority queue, recent ethical
/// walls, department risk, resolution velocity and the policy-update notice.
library;

/// The design's three risk tones.
enum RiskLevel { high, medium, low }

class DashboardKpis {
  const DashboardKpis({
    required this.activeConflicts,
    required this.activeDelta,
    required this.pendingWaivers,
    required this.escalatedMatters,
    required this.clearedToday,
    required this.clearedDeltaPercent,
  });

  final int activeConflicts;
  final int activeDelta;
  final int pendingWaivers;
  final int escalatedMatters;
  final int clearedToday;
  final int clearedDeltaPercent;
}

class DashboardQueueItem {
  const DashboardQueueItem({
    required this.id,
    required this.title,
    required this.risk,
    required this.matterRef,
    required this.daysPending,
  });

  final String id;
  final String title;
  final RiskLevel risk;
  final String matterRef;
  final int daysPending;
}

class EthicalWallEntry {
  const EthicalWallEntry({
    required this.barrier,
    required this.when,
    required this.detail,
    required this.lead,
  });

  final String barrier;
  final String when;
  final String detail;
  final String lead;
}

class DepartmentRisk {
  const DepartmentRisk({
    required this.department,
    required this.percent,
    required this.risk,
  });

  final String department;
  final int percent;
  final RiskLevel risk;
}

class VelocityPoint {
  const VelocityPoint({required this.quarter, required this.days});

  final String quarter;
  final double days;
}

class ResolutionDashboard {
  const ResolutionDashboard({
    required this.kpis,
    required this.queue,
    required this.walls,
    required this.departments,
    required this.riskNote,
    required this.velocity,
    required this.currentAverage,
    required this.policyUpdate,
  });

  final DashboardKpis kpis;
  final List<DashboardQueueItem> queue;
  final List<EthicalWallEntry> walls;
  final List<DepartmentRisk> departments;
  final String riskNote;
  final List<VelocityPoint> velocity;
  final double currentAverage;
  final String policyUpdate;
}

abstract interface class ResolutionDashboardGateway {
  Future<ResolutionDashboard> load();
}
