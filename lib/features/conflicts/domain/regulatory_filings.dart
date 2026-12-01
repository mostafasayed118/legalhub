/// Demo domain for the Stitch "Regulatory Filings Dashboard" (W3 of the Phase
/// 10 gap plan): the filing queue and the header counters.
library;

enum FilingStatus { flagged, inProgress, submitted }

class RegulatoryFiling {
  const RegulatoryFiling({
    required this.id,
    required this.agency,
    required this.description,
    required this.due,
    required this.status,
  });

  final String id;
  final String agency;
  final String description;
  final String due;
  final FilingStatus status;
}

class RegulatoryFilings {
  const RegulatoryFilings({
    required this.pending,
    required this.actionRequired,
    required this.completedMonthly,
    required this.totalCount,
    required this.filings,
  });

  final int pending;
  final int actionRequired;
  final int completedMonthly;
  final int totalCount;
  final List<RegulatoryFiling> filings;
}

abstract interface class RegulatoryFilingsGateway {
  Future<RegulatoryFilings> load();
}
