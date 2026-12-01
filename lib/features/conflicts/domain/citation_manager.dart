/// Demo domain for the Stitch "Citation Manager" (W2 of the Phase 10 gap
/// plan): the matter's cited authorities with their signal and court level.
library;

enum CitationAuthority { supreme, appellate, district }

enum CitationSignal { positive, warning, negative }

class CitationEntry {
  const CitationEntry({
    required this.id,
    required this.caseName,
    required this.citation,
    required this.dateLabel,
    required this.authority,
    required this.signal,
  });

  final String id;
  final String caseName;
  final String citation;
  final String dateLabel;
  final CitationAuthority authority;
  final CitationSignal signal;
}

class CitationManager {
  const CitationManager({required this.matterName, required this.entries});

  final String matterName;
  final List<CitationEntry> entries;
}

abstract interface class CitationManagerGateway {
  Future<CitationManager> load();
}
