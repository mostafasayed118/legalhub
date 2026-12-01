import 'package:legalhub/features/conflicts/domain/case_portfolio.dart';

/// In-memory portfolio mirroring the Stitch sample (24 active cases, 7
/// pending actions, 3 hearings, three tasks and two recent filings).
class FakeCasePortfolioGateway implements CasePortfolioGateway {
  FakeCasePortfolioGateway();

  @override
  Future<CasePortfolio> load() async {
    return const CasePortfolio(
      date: 'October 24, 2023',
      activeCases: 24,
      pendingActions: 7,
      upcomingHearings: 3,
      tasks: <CaseTask>[
        CaseTask(
          title: 'Finalize Deposition - Anderson v. State',
          due: 'Due today at 5:00 PM',
          priority: TaskPriority.urgent,
        ),
        CaseTask(
          title: 'Review Merger Agreement',
          due: 'Due Oct 26',
          priority: TaskPriority.high,
        ),
        CaseTask(
          title: 'Compliance Audit Documentation',
          due: 'Due Oct 30',
          priority: TaskPriority.medium,
        ),
      ],
      filings: <RecentFiling>[
        RecentFiling(
          kind: 'Statutory filing',
          title: 'Form 10-K Amendment',
          matter: 'Global Logistics Corp vs. Revenue Service',
          filer: 'Filer: R. Vance',
          when: '2 hours ago',
        ),
        RecentFiling(
          kind: 'Motion order',
          title: 'Order Granting Continuance',
          matter: 'Smithson Family Trust Litigation',
          filer: 'Clerk 402',
          when: '5 hours ago',
        ),
      ],
      nextHearing: NextHearing(
        when: 'Tomorrow, 9:00 AM',
        venue: 'Superior Court, Room 402B',
        matter: 'Miller v. Harrison',
      ),
    );
  }
}
