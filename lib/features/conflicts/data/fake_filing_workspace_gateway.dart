import 'package:legalhub/features/conflicts/domain/filing_workspace.dart';

/// In-memory filing mirroring the Stitch sample (FIL-9921 draft to the SEC,
/// 3 of 4 attachments, 94% compliance score).
class FakeFilingWorkspaceGateway implements FilingWorkspaceGateway {
  FakeFilingWorkspaceGateway();

  @override
  Future<FilingWorkspace> load() async {
    return const FilingWorkspace(
      reference: 'FIL-9921',
      status: 'Draft',
      agency: 'Securities and Exchange Commission (SEC)',
      complianceScore: 94,
      attachments: <FilingAttachment>[
        FilingAttachment(
          name: 'Form 10-K Summary',
          meta: 'PDF • 2.4 MB',
          uploaded: true,
        ),
        FilingAttachment(
          name: 'Audited Financial Statements',
          meta: 'XLSX • 1.1 MB',
          uploaded: true,
        ),
        FilingAttachment(
          name: 'Affidavit of Compliance',
          meta: 'PDF • pending upload',
          uploaded: false,
        ),
        FilingAttachment(
          name: 'Legal Opinion Letter',
          meta: 'PDF • 850 KB',
          uploaded: true,
        ),
      ],
      checklist: <FilingChecklistItem>[
        FilingChecklistItem(
          label: 'Document upload',
          detail: 'All mandatory fields completed',
          done: true,
        ),
        FilingChecklistItem(
          label: 'Validation check',
          detail: 'SEC format verification passed',
          done: true,
        ),
        FilingChecklistItem(
          label: 'Legal sign-off',
          detail: 'Awaiting Senior Counsel approval',
          done: false,
        ),
        FilingChecklistItem(
          label: 'Transmission',
          detail: 'Final delivery to Agency portal',
          done: false,
        ),
      ],
    );
  }
}
