import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_waiver_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_review_cubit.dart';

void main() {
  group('ConflictWaiverReviewCubit', () {
    test('load resolves the seeded review row', () async {
      final ConflictWaiverReviewCubit cubit = ConflictWaiverReviewCubit(
        FakeConflictWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load('waiver-vanguard');

      expect(cubit.state.view, isA<ViewSuccess<ConflictWaiver>>());
      final ConflictWaiver waiver =
          (cubit.state.view as ViewSuccess<ConflictWaiver>).data;
      expect(waiver.entityName, 'Vanguard Logistics Corp');
      expect(waiver.documents, hasLength(2));
      expect(waiver.history, hasLength(2));
    });

    test('approve persists the approved status', () async {
      final FakeConflictWaiverGateway gateway = FakeConflictWaiverGateway();
      final ConflictWaiverReviewCubit cubit = ConflictWaiverReviewCubit(
        gateway,
      );
      addTearDown(cubit.close);
      await cubit.load('waiver-vanguard');

      final ConflictWaiver? decided = await cubit.decide(approve: true);

      expect(decided, isNotNull);
      expect(decided!.status, WaiverStatus.approved);
      expect(
        (await gateway.find('waiver-vanguard'))!.status,
        WaiverStatus.approved,
      );
    });

    test('request more information moves the row to actionRequired', () async {
      final FakeConflictWaiverGateway gateway = FakeConflictWaiverGateway();
      final ConflictWaiverReviewCubit cubit = ConflictWaiverReviewCubit(
        gateway,
      );
      addTearDown(cubit.close);
      await cubit.load('waiver-vanguard');

      final ConflictWaiver? decided = await cubit.decide(approve: false);

      expect(decided!.status, WaiverStatus.actionRequired);
      expect(
        (await gateway.find('waiver-vanguard'))!.status,
        WaiverStatus.actionRequired,
      );
    });

    test('an unknown id resolves to ViewEmpty', () async {
      final ConflictWaiverReviewCubit cubit = ConflictWaiverReviewCubit(
        FakeConflictWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load('missing');

      expect(cubit.state.view, isA<ViewEmpty<ConflictWaiver>>());
    });

    test('a gateway failure yields ViewError', () async {
      final ConflictWaiverReviewCubit cubit = ConflictWaiverReviewCubit(
        _ThrowingWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load('waiver-vanguard');

      expect(cubit.state.view, isA<ViewError<ConflictWaiver>>());
    });
  });
}

class _ThrowingWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => const <ConflictWaiver>[];

  @override
  Future<ConflictWaiver?> find(String id) async =>
      throw Exception('provider down');

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw UnimplementedError();

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      throw UnimplementedError();
}
