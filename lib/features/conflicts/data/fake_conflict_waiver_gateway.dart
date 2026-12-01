import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// In-memory demo waivers for the W1 surfaces.
///
/// The seed rows mirror the Stitch design's sample set (Vanguard, Nova,
/// TechNexus) plus two extra rows so each filter has more than one result.
/// [request] appends a submitted waiver to the same in-memory list, so the
/// status surface sees it after the request screen pops. Dates are fixed so
/// widget/cubit tests never depend on the clock.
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
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async {
    final ConflictWaiver waiver = ConflictWaiver(
      id: 'waiver-request-${_rows.length + 1}',
      entityName: draft.entityName,
      reference: draft.reference,
      practiceArea: draft.practiceArea,
      submittedAt: _oct26,
      status: WaiverStatus.underReview,
    );
    _rows.insert(0, waiver);
    return waiver;
  }

  static final DateTime _oct12 = DateTime.utc(2023, 10, 12);
  static final DateTime _oct18 = DateTime.utc(2023, 10, 18);
  static final DateTime _oct20 = DateTime.utc(2023, 10, 20);
  static final DateTime _oct24 = DateTime.utc(2023, 10, 24);
  static final DateTime _oct25 = DateTime.utc(2023, 10, 25);
  static final DateTime _oct26 = DateTime.utc(2023, 10, 26);
}
