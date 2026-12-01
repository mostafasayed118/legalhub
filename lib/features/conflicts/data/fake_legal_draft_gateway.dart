import 'package:legalhub/features/conflicts/domain/legal_draft.dart';

/// In-memory draft mirroring the Stitch "Legal Draft Workspace" sample: the
/// Opposition Brief filing preview (142 words) and two citation suggestions.
class FakeLegalDraftGateway implements LegalDraftGateway {
  FakeLegalDraftGateway();

  @override
  Future<LegalDraft> load() async {
    return const LegalDraft(
      project: 'Opposition Brief',
      heading: 'Drafting summary of facts',
      court: 'United States District Court',
      district: 'Northern District of California',
      plaintiff: 'TECH-CORP GLOBAL, INC.',
      defendant: 'NEXUS REGULATORY SYSTEMS,',
      caseNo: '4:23-CV-0892-LHK',
      documentTitle: "DEFENDANT'S OPPOSITION TO MOTION FOR SUMMARY JUDGMENT",
      paragraphs: <String>[
        'Nexus Regulatory Systems has consistently maintained compliance with '
            'the protocols established under the 2021 Data Sovereignty Act. '
            "Plaintiff's assertion that Nexus failed to provide adequate "
            'disclosure regarding algorithmic weightings is fundamentally '
            'flawed and unsupported by the evidentiary record.',
        'The underlying dispute arises from the implementation of the Phase II '
            'encryption standard. On March 14, 2023, Nexus issued a directive '
            'confirming that all legacy systems would be grandfathered into the '
            'new security framework.',
      ],
      wordCount: 142,
      suggestions: <DraftSuggestion>[
        DraftSuggestion(
          id: 'draft-universal-data',
          caseName: 'Universal Data Corp. v. Sec. Tech, Inc.',
          citation: '842 F.3d 1102 (9th Cir. 2017)',
          note:
              'Holding that disclosure requirements under the DSA are '
              'satisfied where reasonable technical documentation is made '
              'available via secure portal.',
          badge: 'Cited 45 times in similar filings',
        ),
        DraftSuggestion(
          id: 'draft-smith',
          caseName: 'Smith v. Regulatory Bd.',
          citation: '301 U.S. 456 (2020)',
          note:
              'Clarifying the "grandfathering" clause relevance to legacy '
              'encryption standards in administrative law contexts.',
          badge: 'Trending in recent Circuit decisions',
        ),
      ],
    );
  }
}
