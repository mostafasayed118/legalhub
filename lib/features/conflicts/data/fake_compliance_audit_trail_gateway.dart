import 'package:legalhub/features/conflicts/domain/compliance_audit_trail.dart';

/// In-memory audit log mirroring the Stitch sample (1,284 events in 24h, 42
/// waiver approvals, 3 flagged conflicts, 1 override, four visible entries).
class FakeComplianceAuditTrailGateway implements ComplianceAuditTrailGateway {
  FakeComplianceAuditTrailGateway();

  @override
  Future<ComplianceAuditTrail> load() async {
    return const ComplianceAuditTrail(
      eventsToday: 1284,
      waiverApprovals: 42,
      flaggedConflicts: 3,
      systemOverrides: 1,
      totalEntries: 1284,
      spotlight:
          'A manual override was performed on Matter M-2023-0012 by Counselor '
          'Marcus Pierce. The justification was verified via Ethical Wall '
          'certification protocols.',
      entries: <AuditEntry>[
        AuditEntry(
          date: 'Oct 24, 2023',
          time: '14:32:11 GMT',
          initials: 'EW',
          name: 'Elizabeth Wright',
          badge: 'ID: 8821-SA',
          action: 'Signed Waiver Approval Protocol',
          matter: 'M-2023-9941',
          status: AuditStatus.verified,
        ),
        AuditEntry(
          date: 'Oct 24, 2023',
          time: '11:15:04 GMT',
          initials: 'JS',
          name: 'James Sterling',
          badge: 'ID: 4110-PT',
          action: 'Conflict Flag Triggered: Adverse Entity Match',
          matter: 'M-2023-8752',
          status: AuditStatus.flagged,
        ),
        AuditEntry(
          date: 'Oct 23, 2023',
          time: '17:45:59 GMT',
          initials: 'MP',
          name: 'Marcus Pierce',
          badge: 'ID: 1002-OC',
          action: 'Manual System Override: Ethical Wall Certified',
          matter: 'M-2023-0012',
          status: AuditStatus.overridden,
        ),
        AuditEntry(
          date: 'Oct 23, 2023',
          time: '09:02:22 GMT',
          initials: 'EW',
          name: 'Elizabeth Wright',
          badge: 'ID: 8821-SA',
          action: 'Document Upload: Signed Engagement Letter',
          matter: 'M-2023-9941',
          status: AuditStatus.verified,
        ),
      ],
    );
  }
}
