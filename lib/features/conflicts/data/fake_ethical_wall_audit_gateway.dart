import 'package:legalhub/features/conflicts/domain/ethical_wall_audit.dart';

/// In-memory wall audit mirroring the Stitch sample data: 98% integrity, four
/// barriers, three feed events and three screened professionals.
class FakeEthicalWallAuditGateway implements EthicalWallAuditGateway {
  FakeEthicalWallAuditGateway();

  @override
  Future<EthicalWallAudit> load() async {
    return const EthicalWallAudit(
      integrityScore: 98,
      barriers: <AuditBarrier>[
        AuditBarrier(
          id: 'barrier-titan',
          matter: 'Project Titan Merger',
          group: 'M&A / Corporate',
          lead: 'Eleanor Vance',
          state: BarrierState.intact,
          days: 45,
        ),
        AuditBarrier(
          id: 'barrier-apex',
          matter: 'Apex vs. Horizon Tech',
          group: 'Litigation IP',
          lead: 'Marcus Thorne',
          state: BarrierState.review,
          days: 12,
        ),
        AuditBarrier(
          id: 'barrier-logistics',
          matter: 'Global Logistics Restructuring',
          group: 'Bankruptcy',
          lead: 'Sarah Jenkins',
          state: BarrierState.intact,
          days: 89,
        ),
        AuditBarrier(
          id: 'barrier-sterling',
          matter: 'Estate of J.R. Sterling',
          group: 'Private Wealth',
          lead: 'David Cho',
          state: BarrierState.intact,
          days: 210,
        ),
      ],
      events: <AuditEvent>[
        AuditEvent(
          kind: AuditEventKind.scan,
          when: '10 mins ago',
          body:
              'Automated DPI inspection across Project Titan document '
              'repositories. No breaches detected.',
        ),
        AuditEvent(
          kind: AuditEventKind.denied,
          when: '45 mins ago',
          body:
              'Attempted cross-wall access by user J.Smith to '
              "'Apex vs. Horizon'. Request automatically denied by policy "
              'engine.',
          quote: 'User lacks required clearance for this specific sub-matter.',
        ),
        AuditEvent(
          kind: AuditEventKind.onboard,
          when: '2 hours ago',
          body:
              'M. Thorne added to Apex vs. Horizon exclusion list pending '
              'secondary conflict check.',
        ),
      ],
      screened: <ScreenedProfessional>[
        ScreenedProfessional(
          name: 'Eleanor Vance',
          role: 'Senior Partner, M&A',
          walls: 4,
        ),
        ScreenedProfessional(
          name: 'Marcus Thorne',
          role: 'Litigation Chair',
          walls: 6,
        ),
        ScreenedProfessional(
          name: 'Sarah Jenkins',
          role: 'Of Counsel',
          walls: 3,
        ),
      ],
    );
  }
}
