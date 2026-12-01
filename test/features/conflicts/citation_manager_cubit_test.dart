import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_citation_manager_gateway.dart';
import 'package:legalhub/features/conflicts/domain/citation_manager.dart';
import 'package:legalhub/features/conflicts/presentation/citation_manager_cubit.dart';

void main() {
  group('CitationManagerCubit', () {
    test('load exposes the six citations', () async {
      final CitationManagerCubit cubit = CitationManagerCubit(
        FakeCitationManagerGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<CitationManager>>());
      expect(cubit.state.entries, hasLength(6));
      expect(cubit.state.total, 6);
    });

    test('authority, signal and search filters combine', () async {
      final CitationManagerCubit cubit = CitationManagerCubit(
        FakeCitationManagerGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setAuthority(CitationAuthority.appellate);
      expect(cubit.state.entries, hasLength(2));

      cubit.setAuthority(null);
      cubit.setSignal(CitationSignal.positive);
      expect(cubit.state.entries, hasLength(4));

      cubit.setSignal(null);
      cubit.search('chevron');
      expect(cubit.state.entries, hasLength(1));

      cubit.search('');
      expect(cubit.state.entries, hasLength(6));
    });

    test('a gateway failure yields ViewError', () async {
      final CitationManagerCubit cubit = CitationManagerCubit(
        _ThrowingCitationGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<CitationManager>>());
    });
  });
}

class _ThrowingCitationGateway implements CitationManagerGateway {
  @override
  Future<CitationManager> load() async => throw Exception('provider down');
}
