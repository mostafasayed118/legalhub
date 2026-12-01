import 'package:legalhub/features/conflicts/domain/conflict_executive_summary.dart';

/// In-memory executive summary mirroring the Stitch light "Executive Summary"
/// sample data: 12,450 checked (+4.2%), average risk 42, waiver rate 87.5%
/// (-1.1%), four area scores and US/EU density.
class FakeConflictExecutiveSummaryGateway
    implements ConflictExecutiveSummaryGateway {
  FakeConflictExecutiveSummaryGateway();

  @override
  Future<ConflictExecutiveSummary> load() async {
    return const ConflictExecutiveSummary(
      kpis: ExecutiveSummaryKpis(
        totalChecked: 12450,
        checkedDeltaPercent: 4.2,
        averageRiskScore: 42,
        waiverApprovalRate: 87.5,
        waiverDeltaPercent: 1.1,
      ),
      areas: <SummaryAreaRisk>[
        SummaryAreaRisk(
          label: 'M&A / Corporate',
          score: 78,
          risk: SummaryRisk.high,
        ),
        SummaryAreaRisk(
          label: 'Commercial Litigation',
          score: 64,
          risk: SummaryRisk.elevated,
        ),
        SummaryAreaRisk(
          label: 'Intellectual Property',
          score: 42,
          risk: SummaryRisk.moderate,
        ),
        SummaryAreaRisk(label: 'Real Estate', score: 21, risk: SummaryRisk.low),
      ],
      density: <DensityEntry>[
        DensityEntry(region: 'US', count: 450),
        DensityEntry(region: 'EU', count: 890),
      ],
    );
  }
}
