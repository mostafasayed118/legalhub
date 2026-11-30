import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/discovery/domain/attorney.dart';
import 'package:legalhub/features/discovery/domain/attorney_gateway.dart';
import 'package:legalhub/features/discovery/presentation/discovery_cubit.dart';

class _SpyAttorneyGateway implements AttorneyGateway {
  int fetches = 0;

  @override
  Future<Result<List<Attorney>>> fetchAttorneys({String query = ''}) async {
    fetches++;
    return const Success<List<Attorney>>(<Attorney>[]);
  }

  @override
  Future<Result<Attorney>> fetchAttorney(String id) {
    throw UnimplementedError('profile reads are outside the list cache');
  }
}

void main() {
  group('DiscoveryCubit list cache (RED — Fix 4b master)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyAttorneyGateway gateway = _SpyAttorneyGateway();
      final DiscoveryCubit cubit = DiscoveryCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyAttorneyGateway gateway = _SpyAttorneyGateway();
      final DiscoveryCubit cubit = DiscoveryCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
