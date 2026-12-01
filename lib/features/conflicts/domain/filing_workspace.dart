/// Demo domain for the Stitch "Filing Submission Workspace" (W3 of the Phase
/// 10 gap plan): the attachments, the checklist and the filing health.
library;

class FilingAttachment {
  const FilingAttachment({
    required this.name,
    required this.meta,
    required this.uploaded,
  });

  final String name;
  final String meta;
  final bool uploaded;
}

class FilingChecklistItem {
  const FilingChecklistItem({
    required this.label,
    required this.detail,
    required this.done,
  });

  final String label;
  final String detail;
  final bool done;
}

class FilingWorkspace {
  const FilingWorkspace({
    required this.reference,
    required this.status,
    required this.agency,
    required this.attachments,
    required this.complianceScore,
    required this.checklist,
  });

  final String reference;
  final String status;
  final String agency;
  final List<FilingAttachment> attachments;
  final int complianceScore;
  final List<FilingChecklistItem> checklist;
}

abstract interface class FilingWorkspaceGateway {
  Future<FilingWorkspace> load();
}
