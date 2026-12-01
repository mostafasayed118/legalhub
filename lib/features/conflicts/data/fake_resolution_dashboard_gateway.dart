import 'package:legalhub/features/conflicts/domain/conflict_dashboard.dart';

/// In-memory dashboard mirroring the Stitch "Conflict Resolution Dashboard"
/// sample data (KPIs 14/28/3/42, two queue rows, two ethical walls, four
/// department risks, and Q1-Q3 velocity averaging 2.4 days).
class FakeResolutionDashboardGateway implements ResolutionDashboardGateway {
  FakeResolutionDashboardGateway();

  @override
  Future<ResolutionDashboard> load() async {
    return const ResolutionDashboard(
      kpis: DashboardKpis(
        activeConflicts: 14,
        activeDelta: 2,
        pendingWaivers: 28,
        escalatedMatters: 3,
        clearedToday: 42,
        clearedDeltaPercent: 12,
      ),
      queue: <DashboardQueueItem>[
        DashboardQueueItem(
          id: 'dashboard-orion',
          title: 'Global Tech Acquisition - Project Orion',
          risk: RiskLevel.high,
          matterRef: '#9928-A',
          daysPending: 3,
        ),
        DashboardQueueItem(
          id: 'dashboard-vance',
          title: 'Estate of H. Vance - Trust Restructure',
          risk: RiskLevel.medium,
          matterRef: '#4410-C',
          daysPending: 1,
        ),
      ],
      walls: <EthicalWallEntry>[
        EthicalWallEntry(
          barrier: 'Meridia Health Merger',
          when: 'Today, 09:14',
          detail:
              'Isolating NY Corporate team from DC Regulatory advisory group.',
          lead: 'J. Sterling (Compliance)',
        ),
        EthicalWallEntry(
          barrier: 'Apex Litigation',
          when: 'Yesterday, 14:30',
          detail:
              'Standard pre-trial screening protocol initiated for temporary '
              'contractors.',
          lead: 'M. Vance (Compliance)',
        ),
      ],
      departments: <DepartmentRisk>[
        DepartmentRisk(
          department: 'Litigation',
          percent: 42,
          risk: RiskLevel.high,
        ),
        DepartmentRisk(
          department: 'Corporate / M&A',
          percent: 28,
          risk: RiskLevel.medium,
        ),
        DepartmentRisk(
          department: 'Intellectual Property',
          percent: 15,
          risk: RiskLevel.low,
        ),
        DepartmentRisk(
          department: 'Real Estate',
          percent: 10,
          risk: RiskLevel.low,
        ),
      ],
      riskNote:
          'Litigation shows elevated risk levels this quarter due to the '
          'recent influx of class-action defenses.',
      velocity: <VelocityPoint>[
        VelocityPoint(quarter: 'Q1', days: 3.1),
        VelocityPoint(quarter: 'Q2', days: 2.8),
        VelocityPoint(quarter: 'Q3', days: 2.4),
      ],
      currentAverage: 2.4,
      policyUpdate:
          'New ABA guidelines regarding lateral hires have been published.',
    );
  }
}
