import 'package:legalhub/features/conflicts/domain/conflict_analytics.dart';

/// In-memory analytics mirroring the Stitch "Conflict Analytics Report"
/// sample data (12 critical / 48 pending / 342 cleared; 45/25/20/10 shares;
/// three flagged entities).
class FakeConflictAnalyticsGateway implements ConflictAnalyticsGateway {
  FakeConflictAnalyticsGateway();

  @override
  Future<ConflictAnalytics> load() async {
    return const ConflictAnalytics(
      kpis: AnalyticsKpis(
        criticalConflicts: 12,
        criticalDelta: 3,
        pendingClearance: 48,
        clearedMatters: 342,
        clearedDeltaPercent: 15,
      ),
      shares: <PracticeAreaShare>[
        PracticeAreaShare(label: 'Corporate', percent: 45),
        PracticeAreaShare(label: 'Litigation', percent: 25),
        PracticeAreaShare(label: 'Real Estate', percent: 20),
        PracticeAreaShare(label: 'IP', percent: 10),
      ],
      flagged: <FlaggedEntity>[
        FlaggedEntity(
          id: 'flagged-aerodynamics',
          name: 'AeroDynamics Global Corp.',
          partner: 'S. Reynolds (M&A)',
          risk: FlaggedRisk.critical,
          status: FlaggedStatus.waiverPending,
        ),
        FlaggedEntity(
          id: 'flagged-technova',
          name: 'TechNova Solutions Ltd.',
          partner: 'M. Chen (IP)',
          risk: FlaggedRisk.elevated,
          status: FlaggedStatus.underReview,
        ),
        FlaggedEntity(
          id: 'flagged-meridian',
          name: 'Meridian Holdings',
          partner: 'L. Barnes (Real Estate)',
          risk: FlaggedRisk.standard,
          status: FlaggedStatus.cleared,
        ),
      ],
    );
  }
}
