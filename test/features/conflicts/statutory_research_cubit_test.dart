import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_statutory_research_gateway.dart';
import 'package:legalhub/features/conflicts/domain/statutory_research.dart';
import 'package:legalhub/features/conflicts/presentation/statutory_research_cubit.dart';

void main() {
  group('StatutoryResearchCubit', () {
    test('load exposes the results and jurisdiction facets', () async {
      final StatutoryResearchCubit cubit = StatutoryResearchCubit(
        FakeStatutoryResearchGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<StatutoryResearch>>());
      expect(cubit.state.results, hasLength(3));
      final StatutoryResearch research =
          (cubit.state.view as ViewSuccess<StatutoryResearch>).data;
      expect(research.jurisdictions, hasLength(3));
    });

    test('search filters over case name, citation and quote', () async {
      final StatutoryResearchCubit cubit = StatutoryResearchCubit(
        FakeStatutoryResearchGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.search('oracle');
      expect(cubit.state.results, hasLength(2));

      cubit.search('sega');
      expect(cubit.state.results, hasLength(1));
      expect(
        cubit.state.results.single.caseName,
        'Sega Enterprises Ltd. v. Accolade, Inc.',
      );

      cubit.search('zzz');
      expect(cubit.state.results, isEmpty);

      cubit.search('');
      expect(cubit.state.results, hasLength(3));
    });

    test('a gateway failure yields ViewError', () async {
      final StatutoryResearchCubit cubit = StatutoryResearchCubit(
        _ThrowingResearchGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<StatutoryResearch>>());
    });
  });
}

class _ThrowingResearchGateway implements StatutoryResearchGateway {
  @override
  Future<StatutoryResearch> load() async => throw Exception('provider down');
}
