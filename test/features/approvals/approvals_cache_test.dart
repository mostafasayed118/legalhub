import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/approvals/domain/approvals_gateway.dart';
import 'package:legalhub/features/approvals/domain/pending_approval.dart';
import 'package:legalhub/features/approvals/presentation/approvals_cubit.dart';
import 'package:legalhub/features/matters/domain/matter.dart';
import 'package:legalhub/features/matters/domain/matter_gateway.dart';

class _SpyApprovalsGateway implements ApprovalsGateway {
  int fetches = 0;
  int writes = 0;

  @override
  Future<Result<List<PendingApproval>>> fetchApprovals({
    ApprovalStatus? status,
  }) async {
    fetches++;
    return const Success<List<PendingApproval>>(<PendingApproval>[]);
  }

  @override
  Future<Result<String>> create(ApprovalDraft draft) async {
    writes++;
    return const Result<String>.success('a-new');
  }

  @override
  Future<Result<void>> decide(
    String id, {
    required bool approve,
    String? note,
  }) async {
    writes++;
    return const Success<void>(null);
  }

  @override
  Future<Result<void>> cancel(String id) async {
    writes++;
    return const Success<void>(null);
  }
}

class _NoMatterGateway implements MatterGateway {
  @override
  Future<Result<List<Matter>>> fetchMatters() async =>
      const Success<List<Matter>>(<Matter>[]);

  @override
  Future<Result<List<Matter>>> searchMatters(
    String query, {
    int limit = 30,
  }) async => const Success<List<Matter>>(<Matter>[]);
}

void main() {
  group('ApprovalsCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyApprovalsGateway gateway = _SpyApprovalsGateway();
      final ApprovalsCubit cubit = ApprovalsCubit(gateway, _NoMatterGateway());
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test(
      'an own write invalidates the cache and the next load re-reads',
      () async {
        final _SpyApprovalsGateway gateway = _SpyApprovalsGateway();
        final ApprovalsCubit cubit = ApprovalsCubit(
          gateway,
          _NoMatterGateway(),
        );
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.fetches, 1);

        final Object? error = await cubit.create(
          const ApprovalDraft(
            organizationId: 'org-1',
            title: 'Cache invalidation',
            kind: ApprovalKind.conflict,
          ),
        );
        expect(error, isNull);
        expect(gateway.fetches, 2);
      },
    );
  });
}
