/// Demo domain for the Stitch "Case Management Dashboard" (W5 of the Phase 10
/// gap plan): the portfolio counters, the priority tasks, the recent filings
/// and the next hearing.
library;

enum TaskPriority { urgent, high, medium }

class CaseTask {
  const CaseTask({
    required this.title,
    required this.due,
    required this.priority,
  });

  final String title;
  final String due;
  final TaskPriority priority;
}

class RecentFiling {
  const RecentFiling({
    required this.kind,
    required this.title,
    required this.matter,
    required this.filer,
    required this.when,
  });

  final String kind;
  final String title;
  final String matter;
  final String filer;
  final String when;
}

class NextHearing {
  const NextHearing({
    required this.when,
    required this.venue,
    required this.matter,
  });

  final String when;
  final String venue;
  final String matter;
}

class CasePortfolio {
  const CasePortfolio({
    required this.date,
    required this.activeCases,
    required this.pendingActions,
    required this.upcomingHearings,
    required this.tasks,
    required this.filings,
    required this.nextHearing,
  });

  final String date;
  final int activeCases;
  final int pendingActions;
  final int upcomingHearings;
  final List<CaseTask> tasks;
  final List<RecentFiling> filings;
  final NextHearing nextHearing;
}

abstract interface class CasePortfolioGateway {
  Future<CasePortfolio> load();
}
