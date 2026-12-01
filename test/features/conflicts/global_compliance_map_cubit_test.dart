import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_global_compliance_map_gateway.dart';
import 'package:legalhub/features/conflicts/domain/global_compliance_map.dart';
import 'package:legalhub/features/conflicts/presentation/global_compliance_map_cubit.dart';

void main() {
  group('GlobalComplianceMapCubit', () {
    test('load exposes the jurisdictions and global matters', () async {
      final GlobalComplianceMapCubit cubit = GlobalComplianceMapCubit(
        FakeGlobalComplianceMapGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<GlobalComplianceMap>>());
      final GlobalComplianceMap map =
          (cubit.state.view as ViewSuccess<GlobalComplianceMap>).data;
      expect(map.jurisdictions, hasLength(1));
      expect(map.matters, hasLength(2));
    });

    test('a gateway failure yields ViewError', () async {
      final GlobalComplianceMapCubit cubit = GlobalComplianceMapCubit(
        _ThrowingMapGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<GlobalComplianceMap>>());
    });
  });
}

class _ThrowingMapGateway implements GlobalComplianceMapGateway {
  @override
  Future<GlobalComplianceMap> load() async => throw Exception('provider down');
}
