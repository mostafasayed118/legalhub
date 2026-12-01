import 'package:legalhub/features/conflicts/domain/global_compliance_map.dart';

/// In-memory compliance map mirroring the Stitch sample data (UK elevated,
/// FCA/PRA, FSMA 2023; two active matters).
class FakeGlobalComplianceMapGateway implements GlobalComplianceMapGateway {
  FakeGlobalComplianceMapGateway();

  @override
  Future<GlobalComplianceMap> load() async {
    return const GlobalComplianceMap(
      jurisdictions: <ComplianceJurisdiction>[
        ComplianceJurisdiction(
          country: 'United Kingdom',
          risk: MapRisk.elevated,
          regulator: 'FCA / PRA',
          statute: 'FSMA 2023',
        ),
      ],
      matters: <GlobalMatter>[
        GlobalMatter(
          id: 'global-orion',
          title: 'Project Orion',
          description: 'Cross-border M&A compliance restructuring.',
          region: 'EU / US',
          status: GlobalMatterStatus.actionRequired,
        ),
        GlobalMatter(
          id: 'global-fintech',
          title: 'Fintech Alpha',
          description: 'Regulatory sandbox application and licensing.',
          region: 'APAC',
          status: GlobalMatterStatus.inReview,
        ),
      ],
    );
  }
}
