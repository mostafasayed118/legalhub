import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_resolution_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_resolution.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_resolution_cubit.dart';

void main() {
  group('ConflictResolutionCubit', () {
    test('load exposes the KPI counts, queue and history', () async {
      final ConflictResolutionCubit cubit = ConflictResolutionCubit(
        FakeConflictResolutionGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<ConflictResolutionOverview>>());
      final ConflictResolutionOverview overview =
          (cubit.state.view as ViewSuccess<ConflictResolutionOverview>).data;
      expect(overview.highRisk, 8);
      expect(overview.activeInvestigations, 14);
      expect(overview.administrativeClearance, 29);
      expect(overview.queue, hasLength(3));
      expect(overview.history, hasLength(3));
    });

    test('a gateway failure yields ViewError', () async {
      final ConflictResolutionCubit cubit = ConflictResolutionCubit(
        _ThrowingResolutionGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<ConflictResolutionOverview>>());
    });
  });
}

class _ThrowingResolutionGateway implements ConflictResolutionGateway {
  @override
  Future<ConflictResolutionOverview> load() async =>
      throw Exception('provider down');
}
