import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// In-memory demo waivers for the W1 surfaces.
///
/// The seed rows mirror the Stitch design's sample set (Vanguard, Nova,
/// TechNexus) plus two extra rows so each filter has more than one result.
/// The Vanguard row carries the review-detail content the Stitch
/// "Waiver Approval Detail" screen shows. [request] appends a submitted
/// waiver and [decide] applies a review decision on the same list, so the
/// status surface sees both. Dates are fixed so tests never depend on the
/// clock.
class FakeConflictWaiverGateway implements ConflictWaiverGateway {
  FakeConflictWaiverGateway();

  final List<ConflictWaiver> _rows = <ConflictWaiver>[
    ConflictWaiver(
      id: 'waiver-vanguard',
      entityName: 'Vanguard Logistics Corp',
      reference: 'VLG-2023-045',
      practiceArea: 'Corporate Litigation',
      submittedAt: _oct25,
      status: WaiverStatus.underReview,
      clientId: 'VLG-8821-NY',
      industry: 'Global Supply Chain & Freight Forwarding',
      jurisdiction: 'Southern District of New York',
      requestId: 'REQ-5520-ALPHA',
      submittedBy: 'Senior Associate Marcus Thorne',
      justification:
          'Pursuant to Rule 1.7 of the New York Rules of Professional '
          'Conduct, I have determined that this dual representation does not '
          'significantly limit our responsibilities to either client. The '
          'matters are wholly unrelated in substance, geography, and '
          'presiding legal frameworks.\n\n'
          'Vanguard Logistics is aware of our ongoing representation of '
          'BlueWater Shipping and has provided preliminary verbal consent, '
          'contingent upon this formal waiver. The strategic value of '
          'maintaining the Vanguard relationship for the Firm\'s Regulatory '
          'Practice outweighs the low probability of cross-matter impact.\n\n'
          'The nature of the conflict is purely structural and does not '
          'involve shared confidential information. We have vetted the '
          'partner-level involvement and confirmed no cross-team '
          'communication since the RFP stage.\n\n'
          'Furthermore, the lead partner for BlueWater has been consulted '
          'and has expressed no objection to our engagement with Vanguard '
          'for this specific regulatory advisory mandate.',
      adverseMatter: 'BlueWater Shipping v. Global Port Authority',
      adverseSummary:
          'Firm represents Plaintiff in this \$200M tort claim. Vanguard is '
          'a 15% shareholder in the defendant entity.',
      safeguardTitle: 'Ethical Wall Implementation',
      safeguardSummary:
          'Total data segregation of the NYC Maritime team from the DC '
          'Regulatory team. No shared internal repositories.',
      documents: const <ConflictWaiverDocument>[
        ConflictWaiverDocument(
          name: 'Waiver_Affidavit_VLG_V1.pdf',
          meta: '2.4 MB • Signed Oct 12',
        ),
        ConflictWaiverDocument(
          name: 'Outside_Counsel_Opinion.pdf',
          meta: '1.1 MB • Reviewed',
        ),
      ],
      history: const <ConflictWaiverHistoryEntry>[
        ConflictWaiverHistoryEntry(
          label: 'Compliance Review Initialed',
          detail: 'Sarah Jenkins • Oct 14, 2023 09:12 AM',
          done: true,
        ),
        ConflictWaiverHistoryEntry(
          label: 'Final Partner Sanction',
          detail: 'Awaiting execution',
          done: false,
        ),
      ],
    ),
    ConflictWaiver(
      id: 'waiver-nova',
      entityName: 'Nova Capital Partners',
      reference: 'NCP-2023-012',
      practiceArea: 'Private Equity Fund',
      submittedAt: _oct20,
      status: WaiverStatus.approved,
    ),
    ConflictWaiver(
      id: 'waiver-technexus',
      entityName: 'TechNexus Corp',
      reference: 'TXN-2023-099',
      practiceArea: 'Intellectual Property',
      submittedAt: _oct24,
      lastActionAt: _oct24,
      status: WaiverStatus.actionRequired,
    ),
    ConflictWaiver(
      id: 'waiver-meridian',
      entityName: 'Meridian Shipping',
      reference: 'MRS-2023-076',
      practiceArea: 'Maritime',
      submittedAt: _oct18,
      status: WaiverStatus.underReview,
    ),
    ConflictWaiver(
      id: 'waiver-atlas',
      entityName: 'Atlas Energy Group',
      reference: 'AEG-2023-031',
      practiceArea: 'Energy',
      submittedAt: _oct12,
      status: WaiverStatus.approved,
    ),
  ];

  @override
  Future<List<ConflictWaiver>> list() async =>
      List<ConflictWaiver>.unmodifiable(_rows);

  @override
  Future<ConflictWaiver?> find(String id) async {
    for (final ConflictWaiver row in _rows) {
      if (row.id == id) {
        return row;
      }
    }
    return null;
  }

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async {
    final ConflictWaiver waiver = ConflictWaiver(
      id: 'waiver-request-${_rows.length + 1}',
      entityName: draft.entityName,
      reference: draft.reference,
      practiceArea: draft.practiceArea,
      submittedAt: _oct26,
      status: WaiverStatus.underReview,
      submittedBy: 'Senior Associate Marcus Thorne',
      requestId: 'REQ-5520-${_rows.length + 1}',
      justification: draft.justification,
    );
    _rows.insert(0, waiver);
    return waiver;
  }

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async {
    final int index = _rows.indexWhere((ConflictWaiver row) => row.id == id);
    if (index < 0) {
      return null;
    }
    final ConflictWaiver decided = _rows[index].withStatus(
      approve ? WaiverStatus.approved : WaiverStatus.actionRequired,
      at: _oct27,
    );
    _rows[index] = decided;
    return decided;
  }

  static final DateTime _oct12 = DateTime.utc(2023, 10, 12);
  static final DateTime _oct18 = DateTime.utc(2023, 10, 18);
  static final DateTime _oct20 = DateTime.utc(2023, 10, 20);
  static final DateTime _oct24 = DateTime.utc(2023, 10, 24);
  static final DateTime _oct25 = DateTime.utc(2023, 10, 25);
  static final DateTime _oct26 = DateTime.utc(2023, 10, 26);
  static final DateTime _oct27 = DateTime.utc(2023, 10, 27);
}
