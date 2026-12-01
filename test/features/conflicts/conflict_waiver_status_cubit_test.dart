import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/conflicts/data/fake_conflict_waiver_gateway.dart';
import 'package:legalhub/features/conflicts/domain/conflict_waiver.dart';
import 'package:legalhub/features/conflicts/presentation/conflict_waiver_status_cubit.dart';

void main() {
  group('ConflictWaiverStatusCubit', () {
    test('load exposes the five demo waivers', () async {
      final ConflictWaiverStatusCubit cubit = ConflictWaiverStatusCubit(
        FakeConflictWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewSuccess<List<ConflictWaiver>>>());
      expect(cubit.state.total, 5);
      expect(cubit.state.waivers, hasLength(5));
    });

    test('setFilter narrows locally and null restores the full list', () async {
      final ConflictWaiverStatusCubit cubit = ConflictWaiverStatusCubit(
        FakeConflictWaiverGateway(),
      );
      addTearDown(cubit.close);
      await cubit.load();

      cubit.setFilter(WaiverStatus.approved);
      expect(cubit.state.waivers, hasLength(2));
      expect(
        cubit.state.waivers.every(
          (ConflictWaiver waiver) => waiver.status == WaiverStatus.approved,
        ),
        isTrue,
      );

      cubit.setFilter(WaiverStatus.actionRequired);
      expect(cubit.state.waivers, hasLength(1));
      expect(cubit.state.waivers.single.entityName, 'TechNexus Corp');

      cubit.setFilter(null);
      expect(cubit.state.waivers, hasLength(5));
      expect(cubit.state.total, 5);
    });

    test('an empty gateway yields ViewEmpty', () async {
      final ConflictWaiverStatusCubit cubit = ConflictWaiverStatusCubit(
        _EmptyWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewEmpty<List<ConflictWaiver>>>());
      expect(cubit.state.waivers, isEmpty);
    });

    test('a gateway failure yields ViewError', () async {
      final ConflictWaiverStatusCubit cubit = ConflictWaiverStatusCubit(
        _ThrowingWaiverGateway(),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.view, isA<ViewError<List<ConflictWaiver>>>());
    });
  });
}

class _EmptyWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => const <ConflictWaiver>[];

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw UnimplementedError();

  @override
  Future<ConflictWaiver?> find(String id) async => null;

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      null;
}

class _ThrowingWaiverGateway implements ConflictWaiverGateway {
  @override
  Future<List<ConflictWaiver>> list() async => throw Exception('provider down');

  @override
  Future<ConflictWaiver> request(ConflictWaiverDraft draft) async =>
      throw UnimplementedError();

  @override
  Future<ConflictWaiver?> find(String id) async => null;

  @override
  Future<ConflictWaiver?> decide(String id, {required bool approve}) async =>
      null;
}
