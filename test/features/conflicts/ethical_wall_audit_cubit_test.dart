import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_ethical_wall_audit_gateway.dart';
import 'package:legalhub/features/conflicts/domain/ethical_wall_audit.dart';
import 'package:legalhub/features/conflicts/presentation/ethical_wall_audit_cubit.dart';

void main() {
  group('EthicalWallAuditCubit', () {
    test('load exposes the score, barriers, feed and screened list', () async {
      final EthicalWallAuditCubit cubit = EthicalWallAuditCubit(
        FakeEthicalWallAuditGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<EthicalWallAudit>>());
      final EthicalWallAudit audit =
          (cubit.state.view as ViewSuccess<EthicalWallAudit>).data;
      expect(audit.integrityScore, 98);
      expect(audit.barriers, hasLength(4));
      expect(audit.events, hasLength(3));
      expect(audit.screened, hasLength(3));
    });

    test('a gateway failure yields ViewError', () async {
      final EthicalWallAuditCubit cubit = EthicalWallAuditCubit(
        _ThrowingAuditGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<EthicalWallAudit>>());
    });
  });
}

class _ThrowingAuditGateway implements EthicalWallAuditGateway {
  @override
  Future<EthicalWallAudit> load() async => throw Exception('provider down');
}
