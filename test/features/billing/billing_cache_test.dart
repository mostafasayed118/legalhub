import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/billing/domain/billing_gateway.dart';
import 'package:legalhub/features/billing/domain/invoice.dart';
import 'package:legalhub/features/billing/presentation/billing_cubit.dart';

class _SpyBillingGateway implements BillingGateway {
  int fetches = 0;

  @override
  Future<Result<List<Invoice>>> fetchInvoices({String? matterId}) async {
    fetches++;
    return const Success<List<Invoice>>(<Invoice>[]);
  }
}

void main() {
  group('BillingCubit list cache (RED — Fix 4b master)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyBillingGateway gateway = _SpyBillingGateway();
      final BillingCubit cubit = BillingCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyBillingGateway gateway = _SpyBillingGateway();
      final BillingCubit cubit = BillingCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
