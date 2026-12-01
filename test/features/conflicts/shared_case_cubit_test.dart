import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_shared_case_gateway.dart';
import 'package:legalhub/features/conflicts/domain/shared_case.dart';
import 'package:legalhub/features/conflicts/presentation/shared_case_cubit.dart';

void main() {
  group('SharedCaseCubit', () {
    test('load exposes the documents, milestones, team and activity', () async {
      final SharedCaseCubit cubit = SharedCaseCubit(FakeSharedCaseGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<SharedCase>>());
      final SharedCase workspace =
          (cubit.state.view as ViewSuccess<SharedCase>).data;
      expect(workspace.matter, 'TechCorp vs. Nexus');
      expect(workspace.documents, hasLength(3));
      expect(workspace.milestones, hasLength(2));
      expect(workspace.team, hasLength(2));
      expect(workspace.activity, hasLength(4));
    });

    test('a gateway failure yields ViewError', () async {
      final SharedCaseCubit cubit = SharedCaseCubit(_ThrowingSharedGateway());
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<SharedCase>>());
    });
  });
}

class _ThrowingSharedGateway implements SharedCaseGateway {
  @override
  Future<SharedCase> load() async => throw Exception('provider down');
}
