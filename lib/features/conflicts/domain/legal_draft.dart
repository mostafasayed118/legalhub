/// Demo domain for the Stitch "Legal Draft Workspace" (W2 of the Phase 10 gap
/// plan): the filing preview and the AI citation suggestions.
library;

class DraftSuggestion {
  const DraftSuggestion({
    required this.id,
    required this.caseName,
    required this.citation,
    required this.note,
    required this.badge,
  });

  final String id;
  final String caseName;
  final String citation;
  final String note;
  final String badge;
}

class LegalDraft {
  const LegalDraft({
    required this.project,
    required this.heading,
    required this.court,
    required this.district,
    required this.plaintiff,
    required this.defendant,
    required this.caseNo,
    required this.documentTitle,
    required this.paragraphs,
    required this.wordCount,
    required this.suggestions,
  });

  final String project;
  final String heading;
  final String court;
  final String district;
  final String plaintiff;
  final String defendant;
  final String caseNo;
  final String documentTitle;
  final List<String> paragraphs;
  final int wordCount;
  final List<DraftSuggestion> suggestions;
}

abstract interface class LegalDraftGateway {
  Future<LegalDraft> load();
}
