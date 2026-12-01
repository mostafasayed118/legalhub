import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_case_portfolio_gateway.dart';
import 'package:legalhub/features/conflicts/domain/case_portfolio.dart';
import 'package:legalhub/features/conflicts/presentation/case_portfolio_cubit.dart';

void main() {
  group('CasePortfolioCubit', () {
    test('load exposes the counters, tasks, filings and hearing', () async {
      final CasePortfolioCubit cubit = CasePortfolioCubit(
        FakeCasePortfolioGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<CasePortfolio>>());
      final CasePortfolio portfolio =
          (cubit.state.view as ViewSuccess<CasePortfolio>).data;
      expect(portfolio.activeCases, 24);
      expect(portfolio.pendingActions, 7);
      expect(portfolio.upcomingHearings, 3);
      expect(portfolio.tasks, hasLength(3));
      expect(portfolio.tasks.first.priority, TaskPriority.urgent);
      expect(portfolio.filings, hasLength(2));
      expect(portfolio.nextHearing.matter, 'Miller v. Harrison');
    });

    test('a gateway failure yields ViewError', () async {
      final CasePortfolioCubit cubit = CasePortfolioCubit(
        _ThrowingPortfolioGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<CasePortfolio>>());
    });
  });
}

class _ThrowingPortfolioGateway implements CasePortfolioGateway {
  @override
  Future<CasePortfolio> load() async => throw Exception('provider down');
}
