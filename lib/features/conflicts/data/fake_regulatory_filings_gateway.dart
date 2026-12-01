import 'package:legalhub/features/conflicts/domain/regulatory_filings.dart';

/// In-memory filings queue mirroring the Stitch sample (14 pending, 3 action
/// required, 82 completed this month, 124 total, five visible filings).
class FakeRegulatoryFilingsGateway implements RegulatoryFilingsGateway {
  FakeRegulatoryFilingsGateway();

  @override
  Future<RegulatoryFilings> load() async {
    return const RegulatoryFilings(
      pending: 14,
      actionRequired: 3,
      completedMonthly: 82,
      totalCount: 124,
      filings: <RegulatoryFiling>[
        RegulatoryFiling(
          id: 'FIL-2024-001',
          agency: 'SEC',
          description: 'Quarterly Form 10-Q Compliance Audit',
          due: 'Oct 14, 2024',
          status: FilingStatus.flagged,
        ),
        RegulatoryFiling(
          id: 'FIL-2024-023',
          agency: 'FINRA',
          description: 'Rule 3110 Supervisory Review',
          due: 'Oct 28, 2024',
          status: FilingStatus.inProgress,
        ),
        RegulatoryFiling(
          id: 'FIL-2023-994',
          agency: 'AML/KYC',
          description: 'Annual Anti-Money Laundering Declaration',
          due: 'Sep 30, 2024',
          status: FilingStatus.submitted,
        ),
        RegulatoryFiling(
          id: 'FIL-2024-045',
          agency: 'SEC',
          description: 'Beneficial Ownership Disclosure',
          due: 'Nov 12, 2024',
          status: FilingStatus.inProgress,
        ),
        RegulatoryFiling(
          id: 'FIL-2023-882',
          agency: 'GDPR',
          description: 'Cross-border Data Transfer Certification',
          due: 'Aug 15, 2024',
          status: FilingStatus.submitted,
        ),
      ],
    );
  }
}
