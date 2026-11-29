import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/pagination.dart';
import 'package:legalhub/features/matters/domain/matter.dart';
import 'package:legalhub/features/matters/domain/matter_gateway.dart';
import 'package:legalhub/features/matters/presentation/matter_cubit.dart';

class _SpyMatterGateway implements MatterGateway {
  int fetches = 0;

  @override
  Future<Result<List<Matter>>> fetchMatters() async {
    fetches++;
    return const Success<List<Matter>>(<Matter>[]);
  }

  @override
  Future<Result<List<Matter>>> searchMatters(
    String query, {
    int limit = kSearchPageSize,
  }) {
    throw UnimplementedError('search reads are outside the list cache');
  }
}

void main() {
  group('MatterCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyMatterGateway gateway = _SpyMatterGateway();
      final MatterCubit cubit = MatterCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyMatterGateway gateway = _SpyMatterGateway();
      final MatterCubit cubit = MatterCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
