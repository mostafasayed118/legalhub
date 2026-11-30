import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/practice_area.dart';
import 'package:legalhub/features/admin/presentation/attorney_admin_cubit.dart';
import 'package:legalhub/features/discovery/domain/attorney.dart';
import 'package:legalhub/features/discovery/domain/attorney_admin_gateway.dart';

class _SpyAttorneyAdminGateway implements AttorneyAdminGateway {
  int fetches = 0;

  @override
  Future<Result<List<Attorney>>> fetchAll() async {
    fetches++;
    return Result<List<Attorney>>.success(<Attorney>[_attorney()]);
  }

  @override
  Future<Result<String>> create(AttorneyDraft draft) async {
    return const Result<String>.success('new-id');
  }

  @override
  Future<Result<void>> update(String id, AttorneyDraft draft) async {
    return const Result<void>.success(null);
  }

  @override
  Future<Result<void>> deactivate(String id) async {
    return const Result<void>.success(null);
  }
}

Attorney _attorney() => Attorney(
  id: 'attorney-1',
  name: 'Layla Mansour',
  practiceArea: PracticeArea.corporate,
  headline: 'Corporate counsel',
  city: 'Cairo',
  specialties: const <String>['corporate'],
  languages: const <String>['EN'],
  yearsExperience: 8,
);

void main() {
  group('AttorneyAdminCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyAttorneyAdminGateway gateway = _SpyAttorneyAdminGateway();
      final AttorneyAdminCubit cubit = AttorneyAdminCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test(
      'an own write invalidates the cache and the reload re-reads',
      () async {
        final _SpyAttorneyAdminGateway gateway = _SpyAttorneyAdminGateway();
        final AttorneyAdminCubit cubit = AttorneyAdminCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetches, 1);

        final bool landed = await cubit.create(
          const AttorneyDraft(displayName: 'New Attorney'),
        );
        expect(landed, isTrue);
        expect(gateway.fetches, 2);
      },
    );
  });
}
