import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_regulatory_filings_gateway.dart';
import 'package:legalhub/features/conflicts/domain/regulatory_filings.dart';
import 'package:legalhub/features/conflicts/presentation/regulatory_filings_cubit.dart';

void main() {
  group('RegulatoryFilingsCubit', () {
    test('load exposes the counters and the five filings', () async {
      final RegulatoryFilingsCubit cubit = RegulatoryFilingsCubit(
        FakeRegulatoryFilingsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<RegulatoryFilings>>());
      final RegulatoryFilings filings =
          (cubit.state.view as ViewSuccess<RegulatoryFilings>).data;
      expect(filings.pending, 14);
      expect(filings.actionRequired, 3);
      expect(filings.completedMonthly, 82);
      expect(filings.totalCount, 124);
      expect(filings.filings, hasLength(5));
      expect(cubit.state.entries, hasLength(5));
    });

    test('the agency filter and the sort narrow the queue', () async {
      final RegulatoryFilingsCubit cubit = RegulatoryFilingsCubit(
        FakeRegulatoryFilingsGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setAgency('SEC');
      expect(cubit.state.entries, hasLength(2));

      cubit.setAgency('AML/KYC');
      expect(cubit.state.entries, hasLength(1));
      expect(cubit.state.entries.single.id, 'FIL-2023-994');

      cubit.setAgency(null);
      cubit.setSort(FilingsSort.urgentOnly);
      expect(cubit.state.entries, hasLength(1));
      expect(cubit.state.entries.single.status, FilingStatus.flagged);

      cubit.setSort(FilingsSort.dueSoonest);
      expect(cubit.state.entries, hasLength(5));
      expect(cubit.state.entries.first.status, FilingStatus.flagged);
    });

    test('a gateway failure yields ViewError', () async {
      final RegulatoryFilingsCubit cubit = RegulatoryFilingsCubit(
        _ThrowingFilingsGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<RegulatoryFilings>>());
      expect(cubit.state.entries, isEmpty);
    });
  });
}

class _ThrowingFilingsGateway implements RegulatoryFilingsGateway {
  @override
  Future<RegulatoryFilings> load() async => throw Exception('provider down');
}
