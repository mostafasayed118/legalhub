import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_api.dart';
import 'package:legalhub/data/conflicts/supabase_conflict_waiver_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';

/// Stub seam: canned pages per offset, records every call.
class _StubWaiverApi implements SupabaseConflictWaiverApi {
  _StubWaiverApi(this.pages);

  final Map<int, List<Map<String, dynamic>>> pages;
  final List<String> calls = <String>[];
  Map<String, dynamic>? createdWith;
  Map<String, dynamic> createdRow = <String, dynamic>{};
  List<Map<String, dynamic>> decideRows = <Map<String, dynamic>>[];

  @override
  Future<List<Map<String, dynamic>>> listWaivers({
    required String organizationId,
    int limit = 200,
    int offset = 0,
  }) async {
    calls.add('list:$organizationId:$limit:$offset');
    return pages[offset] ?? const <Map<String, dynamic>>[];
  }

  @override
  Future<List<Map<String, dynamic>>> createWaiver({
    required String organizationId,
    required String entityName,
    required String reference,
    required String practiceArea,
    required String justification,
    required bool urgent,
  }) async {
    calls.add('create:$organizationId');
    createdWith = <String, dynamic>{
      'entityName': entityName,
      'reference': reference,
      'practiceArea': practiceArea,
      'justification': justification,
      'urgent': urgent,
    };
    return <Map<String, dynamic>>[createdRow];
  }

  @override
  Future<List<Map<String, dynamic>>> decideWaiver({
    required String waiverId,
    required bool approve,
  }) async {
    calls.add('decide:$waiverId:$approve');
    return decideRows;
  }
}

Map<String, dynamic> _row(
  String id, {
  String status = 'under_review',
  String createdAt = '2026-01-02T03:04:05.000Z',
  String? decidedAt,
}) => <String, dynamic>{
  'id': id,
  'organization_id': 'org-1',
  'entity_name': 'Entity $id',
  'reference': 'REF-$id',
  'practice_area': 'Civil',
  'justification': 'Because.',
  'urgent': false,
  'status': status,
  'requested_by': 'user-1',
  'created_at': createdAt,
  'decided_at': decidedAt,
};

void main() {
  group('SupabaseConflictWaiverGateway (LH-AUD-004 first slice)', () {
    test('list maps server rows to domain waivers', () async {
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{
          0: <Map<String, dynamic>>[
            _row('w-1', status: 'approved'),
            _row(
              'w-2',
              status: 'action_required',
              decidedAt: '2026-01-03T00:00:00.000Z',
            ),
          ],
        },
      );
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

      final List<ConflictWaiver> rows = await gateway.list();

      expect(rows, hasLength(2));
      expect(rows[0].id, 'w-1');
      expect(rows[0].status, WaiverStatus.approved);
      expect(rows[0].entityName, 'Entity w-1');
      expect(rows[1].status, WaiverStatus.actionRequired);
      expect(rows[1].lastActionAt?.toUtc(), DateTime.utc(2026, 1, 3));
      expect(api.calls, <String>['list:org-1:200:0']);
    });

    test('list pages until a short page', () async {
      final List<Map<String, dynamic>> page0 =
          List<Map<String, dynamic>>.generate(200, (int i) => _row('w-$i'));
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{
          0: page0,
          200: <Map<String, dynamic>>[_row('w-200')],
        },
      );
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

      final List<ConflictWaiver> rows = await gateway.list();

      expect(rows, hasLength(201));
      expect(api.calls, <String>['list:org-1:200:0', 'list:org-1:200:200']);
    });

    test('find returns the matching row or null', () async {
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{
          0: <Map<String, dynamic>>[_row('w-9')],
        },
      );
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

      expect((await gateway.find('w-9'))?.id, 'w-9');
      expect(await gateway.find('missing'), isNull);
    });

    test('request sends the draft fields and maps the created row', () async {
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{},
      );
      api.createdRow = _row('w-new');
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

      final ConflictWaiver created = await gateway.request(
        const ConflictWaiverDraft(
          entityName: 'Entity w-new',
          reference: 'REF-w-new',
          practiceArea: 'Civil',
          justification: 'Because.',
          urgent: true,
        ),
      );

      expect(created.id, 'w-new');
      expect(created.status, WaiverStatus.underReview);
      expect(api.createdWith?['urgent'], isTrue);
      expect(api.calls, <String>['create:org-1']);
    });

    test('decide maps the decided row; empty result is null', () async {
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{},
      );
      api.decideRows = <Map<String, dynamic>>[
        _row('w-1', status: 'approved', decidedAt: '2026-01-04T00:00:00.000Z'),
      ];
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

      final ConflictWaiver? decided = await gateway.decide(
        'w-1',
        approve: true,
      );
      expect(decided?.status, WaiverStatus.approved);
      expect(api.calls, <String>['decide:w-1:true']);

      api.decideRows = <Map<String, dynamic>>[];
      expect(await gateway.decide('gone', approve: false), isNull);
    });

    test('a missing active organization fails typed, never silently', () async {
      final _StubWaiverApi api = _StubWaiverApi(
        <int, List<Map<String, dynamic>>>{},
      );
      final SupabaseConflictWaiverGateway gateway =
          SupabaseConflictWaiverGateway(api, organizationId: () => null);

      await expectLater(
        gateway.list(),
        throwsA(
          isA<SupabaseConflictWaiverException>().having(
            (SupabaseConflictWaiverException e) => e.kind,
            'kind',
            SupabaseConflictWaiverFailureKind.unknown,
          ),
        ),
      );
      expect(api.calls, isEmpty);
    });

    test(
      'an unknown server status is provider drift, not a silent map',
      () async {
        final _StubWaiverApi api = _StubWaiverApi(
          <int, List<Map<String, dynamic>>>{
            0: <Map<String, dynamic>>[_row('w-x', status: 'bogus')],
          },
        );
        final SupabaseConflictWaiverGateway gateway =
            SupabaseConflictWaiverGateway(api, organizationId: () => 'org-1');

        await expectLater(gateway.list(), throwsA(isA<FormatException>()));
      },
    );
  });
}
