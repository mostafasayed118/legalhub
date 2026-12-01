import 'package:legalhub/features/conflicts/domain/citation_manager.dart';

/// In-memory citations mirroring the Stitch "Citation Manager" sample data
/// for matter "Project Mercury": 3 Supreme Court, 2 Appellate, 1 District.
class FakeCitationManagerGateway implements CitationManagerGateway {
  FakeCitationManagerGateway();

  @override
  Future<CitationManager> load() async {
    return const CitationManager(
      matterName: 'Project Mercury',
      entries: <CitationEntry>[
        CitationEntry(
          id: 'citation-chevron',
          caseName:
              'Chevron U.S.A., Inc. v. Natural Resources Defense Council, Inc.',
          citation: '467 U.S. 837 (1984)',
          dateLabel: 'Oct 12, 2023',
          authority: CitationAuthority.supreme,
          signal: CitationSignal.positive,
        ),
        CitationEntry(
          id: 'citation-auer',
          caseName: 'Auer v. Robbins',
          citation: '519 U.S. 452 (1997)',
          dateLabel: 'Nov 03, 2023',
          authority: CitationAuthority.supreme,
          signal: CitationSignal.warning,
        ),
        CitationEntry(
          id: 'citation-marbury',
          caseName: 'Marbury v. Madison',
          citation: '5 U.S. 137 (1803)',
          dateLabel: 'Jan 15, 2024',
          authority: CitationAuthority.supreme,
          signal: CitationSignal.positive,
        ),
        CitationEntry(
          id: 'citation-loper',
          caseName: 'Loper Bright Enterprises v. Raimondo',
          citation: '45 F.4th 359 (D.C. Cir. 2022)',
          dateLabel: 'Jan 22, 2024',
          authority: CitationAuthority.appellate,
          signal: CitationSignal.negative,
        ),
        CitationEntry(
          id: 'citation-kisor',
          caseName: 'Kisor v. Wilkie',
          citation: '869 F.3d 1360 (Fed. Cir. 2017)',
          dateLabel: 'Feb 10, 2024',
          authority: CitationAuthority.appellate,
          signal: CitationSignal.positive,
        ),
        CitationEntry(
          id: 'citation-relentless',
          caseName: "Relentless, Inc. v. Dep't of Com.",
          citation: '623 F. Supp. 3d 1 (D.R.I. 2022)',
          dateLabel: 'Feb 14, 2024',
          authority: CitationAuthority.district,
          signal: CitationSignal.positive,
        ),
      ],
    );
  }
}
