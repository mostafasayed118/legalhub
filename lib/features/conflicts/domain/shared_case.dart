/// Demo domain for the Stitch "Shared Case Workspace" (W2 of the Phase 10 gap
/// plan): the matter, shared documents, progression, team and activity feed.
library;

enum SharedDocStatus { drafting, review, filed }

class SharedDoc {
  const SharedDoc({
    required this.id,
    required this.name,
    required this.modified,
    required this.status,
  });

  final String id;
  final String name;
  final String modified;
  final SharedDocStatus status;
}

class MatterMilestone {
  const MatterMilestone({
    required this.date,
    required this.title,
    required this.body,
  });

  final String date;
  final String title;
  final String body;
}

class TeamMember {
  const TeamMember({
    required this.initials,
    required this.name,
    required this.role,
    required this.status,
  });

  final String initials;
  final String name;
  final String role;
  final String status;
}

class ActivityEntry {
  const ActivityEntry({
    required this.actor,
    required this.action,
    required this.when,
  });

  final String actor;
  final String action;
  final String when;
}

class SharedCase {
  const SharedCase({
    required this.matter,
    required this.description,
    required this.documents,
    required this.milestones,
    required this.team,
    required this.activity,
  });

  final String matter;
  final String description;
  final List<SharedDoc> documents;
  final List<MatterMilestone> milestones;
  final List<TeamMember> team;
  final List<ActivityEntry> activity;
}

abstract interface class SharedCaseGateway {
  Future<SharedCase> load();
}
