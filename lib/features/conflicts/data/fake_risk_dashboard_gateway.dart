import 'package:legalhub/features/conflicts/domain/risk_dashboard.dart';

/// In-memory risk dashboard mirroring the Stitch sample data.
class FakeRiskDashboardGateway implements RiskDashboardGateway {
  FakeRiskDashboardGateway();

  @override
  Future<RiskDashboard> load() async {
    return const RiskDashboard(
      kpis: RiskDashboardKpis(
        activeWaivers: 12,
        pendingReviews: 4,
        directConflicts: 2,
      ),
      distribution: <RiskDistribution>[
        RiskDistribution(
          area: 'Corporate M&A',
          volatilityPercent: 42,
          band: 'Strategic (High)',
        ),
        RiskDistribution(
          area: 'Intellectual Property',
          volatilityPercent: 18,
          band: 'Standard',
        ),
        RiskDistribution(
          area: 'Global Litigation',
          volatilityPercent: 64,
          band: 'Conflict Danger',
        ),
      ],
      pipeline: <PipelineEntry>[
        PipelineEntry(stage: PipelineStage.drafting, count: 8),
        PipelineEntry(stage: PipelineStage.legalReview, count: 14),
        PipelineEntry(stage: PipelineStage.signature, count: 3),
        PipelineEntry(stage: PipelineStage.filed, count: 22),
      ],
      alerts: <RiskAlert>[
        RiskAlert(
          kind: RiskAlertKind.critical,
          when: '2h ago',
          title: 'Vanguard Tech vs. Meridian Corp',
          body:
              'Identified direct adverse interest in Intellectual Property '
              'filing #402-A.',
        ),
        RiskAlert(
          kind: RiskAlertKind.advisory,
          when: '5h ago',
          title: 'Global Logistics Merger',
          body:
              'Potential ethical screen required for incoming Associate from '
              'previous firm.',
        ),
        RiskAlert(
          kind: RiskAlertKind.update,
          when: 'Yesterday',
          title: 'Monthly Audit Trail Exported',
          body: 'Compliance report for Q3 is now available for partner review.',
        ),
      ],
      documents: <RiskDocument>[
        RiskDocument(
          name: 'Conflict_Waiver_Merger_Final.pdf',
          meta: 'Signed by Partner J. Doe • 12.4 MB',
        ),
        RiskDocument(
          name: 'Ethical_Screening_Protocol_V2.docx',
          meta: 'Active Document • 2.1 MB',
        ),
        RiskDocument(
          name: 'Archive_Manifest_2023.xlsx',
          meta: 'ReadOnly • 0.8 MB',
        ),
      ],
    );
  }
}
