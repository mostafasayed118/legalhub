import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api_impl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('SupabaseConflictWaiverApiImpl', () {
    late List<String> calls;
    late List<Map<String, dynamic>> paramsLog;
    late Map<String, Object?> data;
    late Map<String, PostgrestException> errors;
    late SupabaseConflictWaiverApiImpl api;

    setUp(() {
      calls = <String>[];
      paramsLog = <Map<String, dynamic>>[];
      data = <String, Object?>{};
      errors = <String, PostgrestException>{};
      api = SupabaseConflictWaiverApiImpl((
        String function,
        Map<String, dynamic> params,
      ) async {
        calls.add(function);
        paramsLog.add(params);
        final PostgrestException? error = errors[function];
        if (error != null) {
          throw error;
        }
        return PostgrestResponse<dynamic>(data: data[function], count: 0);
      });
    });

    test(
      'listWaivers sends org + page window to list_conflict_waivers',
      () async {
        data['list_conflict_waivers'] = <dynamic>[
          <String, dynamic>{'id': 'w-1'},
          'not-a-map',
        ];

        final List<Map<String, dynamic>> rows = await api.listWaivers(
          organizationId: 'org-1',
          limit: 50,
          offset: 100,
        );

        expect(rows, hasLength(1));
        expect(calls, <String>['list_conflict_waivers']);
        expect(paramsLog.single, <String, dynamic>{
          'p_organization_id': 'org-1',
          'p_limit': 50,
          'p_offset': 100,
        });
      },
    );

    test(
      'createWaiver sends the draft fields to create_conflict_waiver',
      () async {
        data['create_conflict_waiver'] = <dynamic>[
          <String, dynamic>{'id': 'w-2'},
        ];

        final List<Map<String, dynamic>> rows = await api.createWaiver(
          organizationId: 'org-1',
          entityName: 'Acme',
          reference: 'REF-1',
          practiceArea: 'Civil',
          justification: 'Because.',
          urgent: true,
        );

        expect(rows, hasLength(1));
        expect(calls, <String>['create_conflict_waiver']);
        expect(paramsLog.single['p_urgent'], isTrue);
        expect(paramsLog.single['p_entity_name'], 'Acme');
      },
    );

    test('decideWaiver sends id + approve to decide_conflict_waiver', () async {
      data['decide_conflict_waiver'] = <dynamic>[
        <String, dynamic>{'id': 'w-3', 'status': 'approved'},
      ];

      final List<Map<String, dynamic>> rows = await api.decideWaiver(
        waiverId: 'w-3',
        approve: true,
      );

      expect(rows.single['status'], 'approved');
      expect(paramsLog.single, <String, dynamic>{
        'p_id': 'w-3',
        'p_approve': true,
      });
    });

    test('maps a permission denial to the denied kind', () async {
      errors['list_conflict_waivers'] = const PostgrestException(
        message: 'permission denied',
      );

      await expectLater(
        api.listWaivers(organizationId: 'org-1'),
        throwsA(
          isA<SupabaseConflictWaiverException>().having(
            (SupabaseConflictWaiverException e) => e.kind,
            'kind',
            SupabaseConflictWaiverFailureKind.denied,
          ),
        ),
      );
    });

    test(
      'maps an unspecified raise to unknown with the fixed message',
      () async {
        errors['decide_conflict_waiver'] = const PostgrestException(
          message: 'provider hiccup',
        );

        await expectLater(
          api.decideWaiver(waiverId: 'w-1', approve: false),
          throwsA(
            isA<SupabaseConflictWaiverException>()
                .having(
                  (SupabaseConflictWaiverException e) => e.kind,
                  'kind',
                  SupabaseConflictWaiverFailureKind.unknown,
                )
                .having(
                  (SupabaseConflictWaiverException e) => e.message,
                  'message',
                  conflictWaiverRequestFailedMessage,
                ),
          ),
        );
      },
    );
  });
}
