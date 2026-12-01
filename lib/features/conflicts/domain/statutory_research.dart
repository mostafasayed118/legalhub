/// Demo domain for the Stitch "Statutory Research Browser" (W2 of the Phase 10
/// gap plan): the case-law results and the jurisdiction facets.
library;

class ResearchResult {
  const ResearchResult({
    required this.id,
    required this.caseName,
    required this.citation,
    required this.court,
    required this.matchPercent,
    required this.quote,
  });

  final String id;
  final String caseName;
  final String citation;
  final String court;
  final int matchPercent;
  final String quote;
}

class JurisdictionFacet {
  const JurisdictionFacet({required this.label, required this.count});

  final String label;
  final int count;
}

class StatutoryResearch {
  const StatutoryResearch({required this.results, required this.jurisdictions});

  final List<ResearchResult> results;
  final List<JurisdictionFacet> jurisdictions;
}

abstract interface class StatutoryResearchGateway {
  Future<StatutoryResearch> load();
}
