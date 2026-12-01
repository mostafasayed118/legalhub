import 'package:legalhub/features/conflicts/domain/statutory_research.dart';

/// In-memory research results mirroring the Stitch "Statutory Research
/// Browser" sample set (Google v. Oracle 98%, Oracle v. Google 84%, Sega v.
/// Accolade 76%) plus the three jurisdiction facets.
class FakeStatutoryResearchGateway implements StatutoryResearchGateway {
  FakeStatutoryResearchGateway();

  @override
  Future<StatutoryResearch> load() async {
    return const StatutoryResearch(
      results: <ResearchResult>[
        ResearchResult(
          id: 'research-google-oracle',
          caseName: 'Google LLC v. Oracle America, Inc.',
          citation: '593 U.S. ___ (2021)',
          court: 'Supreme Court of the United States',
          matchPercent: 98,
          quote:
              "...Google's copying of the API to allow programmers to work in "
              'a new and creative program was fair use of that material as a '
              'matter of law. The doctrine of fair use in the context of '
              'software development requires a flexible approach...',
        ),
        ResearchResult(
          id: 'research-oracle-google',
          caseName: 'Oracle America, Inc. v. Google Inc.',
          citation: '750 F.3d 1339 (Fed. Cir. 2014)',
          court: 'U.S. Court of Appeals, Federal Circuit',
          matchPercent: 84,
          quote:
              'The court found that the declaring code and the structure, '
              'sequence, and organization of the API packages are entitled to '
              "copyright protection, reversing the district court's decision "
              'on software copyrightability...',
        ),
        ResearchResult(
          id: 'research-sega-accolade',
          caseName: 'Sega Enterprises Ltd. v. Accolade, Inc.',
          citation: '977 F.2d 1510 (9th Cir. 1992)',
          court: 'U.S. Court of Appeals, Ninth Circuit',
          matchPercent: 76,
          quote:
              "Intermediate copying of a computer program's object code as a "
              'necessary step in the reverse engineering process is a fair use '
              'as a matter of law, where disassembly is the only way to gain '
              'access...',
        ),
      ],
      jurisdictions: <JurisdictionFacet>[
        JurisdictionFacet(label: 'Supreme Court', count: 42),
        JurisdictionFacet(label: '9th Circuit', count: 128),
        JurisdictionFacet(label: '2nd Circuit', count: 89),
      ],
    );
  }
}
