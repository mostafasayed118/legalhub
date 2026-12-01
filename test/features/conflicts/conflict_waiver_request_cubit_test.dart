import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_waiver_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_request_cubit.dart';

void main() {
  group('ConflictWaiverRequestCubit', () {
    test('submit appends the waiver and returns it', () async {
      final FakeConflictWaiverGateway gateway = FakeConflictWaiverGateway();
      final ConflictWaiverRequestCubit cubit = ConflictWaiverRequestCubit(
        gateway,
      );
      addTearDown(cubit.close);

      final ConflictWaiver? created = await cubit.submit(
        const ConflictWaiverDraft(
          entityName: 'Acme Holdings',
          reference: 'ACM-2024-001',
          practiceArea: 'Antitrust',
          justification:
              'A sufficiently long justification for the demo submission.',
          urgent: true,
        ),
      );

      expect(created, isNotNull);
      expect(created!.entityName, 'Acme Holdings');
      expect(created.status, WaiverStatus.underReview);
      expect(cubit.state.submitting, isFalse);
      expect(cubit.state.failed, isFalse);

      final List<ConflictWaiver> rows = await gateway.list();
      expect(rows, hasLength(6));
      expect(rows.first.entityName, 'Acme Holdings');
    });

    test('a throwing gateway yields failed and null', () async {
      final ConflictWaiverRequestCubit cubit = ConflictWaiverRequestCubit(
        _ThrowingWaiverGateway(),
      );
      addTearDown(cubit.close);

      final ConflictWaiver? created = await cubit.submit(
        const ConflictWaiverDraft(
          entityName: 'Acme',
          reference: 'ACM-1',
          practiceArea: 'IP',
          justification: 'A sufficiently long justification for the demo.',
          urgent: false,
        ),
      );

      expect(created, isNull);
      expect(cubit.state.failed, isTrue);
      expect(cubit.state.submitting, isFalse);
    });
  });
}

class _ThrowingWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => const <ConflictWaiver>[];

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw Exception('provider down');

  @override
  Future<ConflictWaiver?> find(String id) async => null;

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      null;
}
