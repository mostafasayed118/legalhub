import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/data/admin/supabase_platform_admin_api_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// LH-AUD-003 (wave 2): admin lists must not silently truncate at the first
/// 200-row page. The RPCs accept `p_limit`/`p_offset`; the impl must keep
/// paging until a short page returns.
void main() {
  group('SupabasePlatformAdminApiImpl pagination (LH-AUD-003)', () {
    List<Map<String, dynamic>> rows(String prefix, int start, int count) =>
        List<Map<String, dynamic>>.generate(
          count,
          (int i) => <String, dynamic>{'id': '$prefix-${start + i}'},
        );

    SupabasePlatformAdminApiImpl pagingApi({
      required Map<String, int> totals,
      required List<String> calls,
    }) {
      return SupabasePlatformAdminApiImpl((
        String function,
        Map<String, dynamic> params,
      ) async {
        final int offset =
            (params['p_offset'] as int?) ??
            (params.values.length > 1 ? params.values.last as int : 0);
        calls.add('$function:$offset');
        final int total = totals[function] ?? 0;
        final int remaining = total - offset;
        final int count = remaining < 0
            ? 0
            : (remaining > 200 ? 200 : remaining);
        return PostgrestResponse<dynamic>(
          data: rows(function, offset, count),
          count: total,
        );
      });
    }

    test('listOrganizations pages past 200 rows', () async {
      final List<String> calls = <String>[];
      final SupabasePlatformAdminApiImpl api = pagingApi(
        totals: <String, int>{'list_organizations_metadata': 450},
        calls: calls,
      );

      final List<Map<String, dynamic>> result = await api.listOrganizations();

      expect(result, hasLength(450));
      expect(calls, <String>[
        'list_organizations_metadata:0',
        'list_organizations_metadata:200',
        'list_organizations_metadata:400',
      ]);
    });

    test('listMembers pages past 200 rows', () async {
      final List<String> calls = <String>[];
      final SupabasePlatformAdminApiImpl api = pagingApi(
        totals: <String, int>{'list_members_metadata': 201},
        calls: calls,
      );

      final List<Map<String, dynamic>> result = await api.listMembers();

      expect(result, hasLength(201));
      expect(calls, <String>[
        'list_members_metadata:0',
        'list_members_metadata:200',
      ]);
    });

    test('readPlatformAudit pages past 200 rows', () async {
      final List<String> calls = <String>[];
      final SupabasePlatformAdminApiImpl api = pagingApi(
        totals: <String, int>{'read_platform_audit': 400},
        calls: calls,
      );

      final List<Map<String, dynamic>> result = await api.readPlatformAudit();

      expect(result, hasLength(400));
      expect(calls, <String>[
        'read_platform_audit:0',
        'read_platform_audit:200',
        'read_platform_audit:400',
      ]);
    });

    test('readOrgAudit pages past 200 rows', () async {
      final List<String> calls = <String>[];
      final SupabasePlatformAdminApiImpl api = pagingApi(
        totals: <String, int>{'read_org_audit': 250},
        calls: calls,
      );

      final List<Map<String, dynamic>> result = await api.readOrgAudit('org-1');

      expect(result, hasLength(250));
      expect(calls, <String>['read_org_audit:0', 'read_org_audit:200']);
    });

    test('a short first page stops after one call', () async {
      final List<String> calls = <String>[];
      final SupabasePlatformAdminApiImpl api = pagingApi(
        totals: <String, int>{'list_organizations_metadata': 3},
        calls: calls,
      );

      final List<Map<String, dynamic>> result = await api.listOrganizations();

      expect(result, hasLength(3));
      expect(calls, <String>['list_organizations_metadata:0']);
    });
  });
}
