/// Demo domain for the Stitch "Compliance Audit Trail" (W5 of the Phase 10 gap
/// plan): the immutable conflict log and its 24-hour counters.
library;

enum AuditStatus { verified, flagged, overridden }

class AuditEntry {
  const AuditEntry({
    required this.date,
    required this.time,
    required this.initials,
    required this.name,
    required this.badge,
    required this.action,
    required this.matter,
    required this.status,
  });

  final String date;
  final String time;
  final String initials;
  final String name;
  final String badge;
  final String action;
  final String matter;
  final AuditStatus status;
}

class ComplianceAuditTrail {
  const ComplianceAuditTrail({
    required this.eventsToday,
    required this.waiverApprovals,
    required this.flaggedConflicts,
    required this.systemOverrides,
    required this.totalEntries,
    required this.spotlight,
    required this.entries,
  });

  final int eventsToday;
  final int waiverApprovals;
  final int flaggedConflicts;
  final int systemOverrides;
  final int totalEntries;
  final String spotlight;
  final List<AuditEntry> entries;
}

abstract interface class ComplianceAuditTrailGateway {
  Future<ComplianceAuditTrail> load();
}
