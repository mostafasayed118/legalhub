/// Demo domain for the Stitch "Conflict Analytics: Ethical Wall Audit" (W1 of
/// the Phase 10 gap plan): the integrity score, the active barriers, the live
/// audit feed and the highly screened professionals.
library;

enum BarrierState { intact, review }

class AuditBarrier {
  const AuditBarrier({
    required this.id,
    required this.matter,
    required this.group,
    required this.lead,
    required this.state,
    required this.days,
  });

  final String id;
  final String matter;
  final String group;
  final String lead;
  final BarrierState state;
  final int days;
}

enum AuditEventKind { scan, denied, onboard }

class AuditEvent {
  const AuditEvent({
    required this.kind,
    required this.when,
    required this.body,
    this.quote,
  });

  final AuditEventKind kind;
  final String when;
  final String body;
  final String? quote;
}

class ScreenedProfessional {
  const ScreenedProfessional({
    required this.name,
    required this.role,
    required this.walls,
  });

  final String name;
  final String role;
  final int walls;
}

class EthicalWallAudit {
  const EthicalWallAudit({
    required this.integrityScore,
    required this.barriers,
    required this.events,
    required this.screened,
  });

  final int integrityScore;
  final List<AuditBarrier> barriers;
  final List<AuditEvent> events;
  final List<ScreenedProfessional> screened;
}

abstract interface class EthicalWallAuditGateway {
  Future<EthicalWallAudit> load();
}
