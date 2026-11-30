import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/admin/platform_admin_gateway.dart';
import 'package:legalhub/features/admin/presentation/platform_admin_cubit.dart';

class _SpyPlatformAdminGateway implements PlatformAdminGateway {
  int orgCalls = 0;
  int memberCalls = 0;

  @override
  Future<OrgOutcome<List<OrganizationSummary>>> listOrganizations() async {
    orgCalls++;
    return const OrgOutcome<List<OrganizationSummary>>.success(
      <OrganizationSummary>[],
    );
  }

  @override
  Future<OrgOutcome<List<OrgMember>>> listMembers() async {
    memberCalls++;
    return const OrgOutcome<List<OrgMember>>.success(<OrgMember>[]);
  }

  @override
  Future<OrgOutcome<void>> suspendMembership({
    required String organizationId,
    required String userId,
  }) async {
    return const OrgOutcome<void>.success(null);
  }

  @override
  Future<OrgOutcome<void>> reactivateMembership({
    required String organizationId,
    required String userId,
  }) async {
    return const OrgOutcome<void>.success(null);
  }

  @override
  Future<OrgOutcome<void>> deleteDemoAccount({required String userId}) async {
    return const OrgOutcome<void>.success(null);
  }

  @override
  Future<OrgOutcome<List<AuditEntry>>> readPlatformAudit() async {
    return const OrgOutcome<List<AuditEntry>>.success(<AuditEntry>[]);
  }

  @override
  Future<OrgOutcome<List<AuditEntry>>> readOrgAudit({
    required String organizationId,
  }) async {
    return const OrgOutcome<List<AuditEntry>>.success(<AuditEntry>[]);
  }
}

void main() {
  group('PlatformAdminCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves both lists from the short-TTL cache', () async {
      final _SpyPlatformAdminGateway gateway = _SpyPlatformAdminGateway();
      final PlatformAdminCubit cubit = PlatformAdminCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.orgCalls, 1);
      expect(gateway.memberCalls, 1);
    });

    test(
      'an own action invalidates both lists and the next re-navigation is a cache hit',
      () async {
        final _SpyPlatformAdminGateway gateway = _SpyPlatformAdminGateway();
        final PlatformAdminCubit cubit = PlatformAdminCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.orgCalls, 1);
        expect(gateway.memberCalls, 1);

        final Object? failure = await cubit.suspendMembership(
          organizationId: 'org-1',
          userId: 'user-1',
        );
        expect(failure, isNull);

        await cubit.load();
        expect(
          gateway.orgCalls,
          2,
          reason: 'the action invalidated the orgs cache',
        );
        expect(
          gateway.memberCalls,
          2,
          reason: 'the action invalidated the members cache',
        );

        await cubit.load();
        expect(gateway.orgCalls, 2, reason: 'the re-navigation is a cache hit');
        expect(
          gateway.memberCalls,
          2,
          reason: 'the re-navigation is a cache hit',
        );
      },
    );
  });
}
