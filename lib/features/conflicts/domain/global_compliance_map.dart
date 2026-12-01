/// Demo domain for the Stitch "Global Compliance Map" (W3 of the Phase 10 gap
/// plan): the jurisdiction risk cards and the active global matters.
library;

enum MapRisk { elevated, moderate, standard }

class ComplianceJurisdiction {
  const ComplianceJurisdiction({
    required this.country,
    required this.risk,
    required this.regulator,
    required this.statute,
  });

  final String country;
  final MapRisk risk;
  final String regulator;
  final String statute;
}

enum GlobalMatterStatus { actionRequired, inReview }

class GlobalMatter {
  const GlobalMatter({
    required this.id,
    required this.title,
    required this.description,
    required this.region,
    required this.status,
  });

  final String id;
  final String title;
  final String description;
  final String region;
  final GlobalMatterStatus status;
}

class GlobalComplianceMap {
  const GlobalComplianceMap({
    required this.jurisdictions,
    required this.matters,
  });

  final List<ComplianceJurisdiction> jurisdictions;
  final List<GlobalMatter> matters;
}

abstract interface class GlobalComplianceMapGateway {
  Future<GlobalComplianceMap> load();
}
