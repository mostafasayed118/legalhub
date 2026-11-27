import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/practice_area.dart';
import 'package:legalhub/core/state/view_state.dart';
import 'package:legalhub/features/admin/presentation/attorney_admin_cubit.dart';
import 'package:legalhub/features/admin/presentation/attorney_admin_state.dart';
import 'package:legalhub/features/discovery/domain/attorney.dart';
import 'package:legalhub/features/discovery/domain/attorney_admin_gateway.dart';

const AppError _denied = AppError(
  code: 'attorney_read_denied',
  userMessage: 'denied',
  kind: AppErrorKind.denied,
);

const AppError _writeFailed = AppError(
  code: 'attorney_write_failed',
  userMessage: 'write failed',
);

/// Publishes one completable read per [fetchAll] so a test can hold the fetch
/// open, inspect the in-flight state, and resolve with a chosen result.
class _ControllableGateway implements AttorneyAdminGateway {
  final List<Completer<Result<List<Attorney>>>> _reads =
      <Completer<Result<List<Attorney>>>>[];
  int fetchCalls = 0;
  bool throwOnFetch = false;
  AppError? writeError;

  @override
  Future<Result<List<Attorney>>> fetchAll() {
    fetchCalls += 1;
    if (throwOnFetch) {
      throw StateError('test fetch throw');
    }
    final Completer<Result<List<Attorney>>> completer =
        Completer<Result<List<Attorney>>>();
    _reads.add(completer);
    return completer.future;
  }

  Future<void> completeRead(Result<List<Attorney>> result) async {
    _reads.removeAt(0).complete(result);
    await Future<void>.delayed(Duration.zero);
  }

  @override
  Future<Result<String>> create(AttorneyDraft draft) async {
    return writeError == null
        ? const Result<String>.success('created-id')
        : Result<String>.failure(writeError!);
  }

  @override
  Future<Result<void>> update(String id, AttorneyDraft draft) async {
    return writeError == null
        ? const Result<void>.success(null)
        : Result<void>.failure(writeError!);
  }

  @override
  Future<Result<void>> deactivate(String id) async {
    return writeError == null
        ? const Result<void>.success(null)
        : Result<void>.failure(writeError!);
  }
}

Attorney _attorney(String id, String name) => Attorney(
  id: id,
  name: name,
  practiceArea: PracticeArea.corporate,
  headline: 'Corporate counsel',
  city: 'Cairo',
  specialties: const <String>['corporate'],
  languages: const <String>['EN'],
  yearsExperience: 8,
);

AttorneyAdminState _loadedState(Attorney attorney) => AttorneyAdminState(
  attorneys: ViewSuccess<List<Attorney>>(<Attorney>[attorney]),
);

void main() {
  late _ControllableGateway gateway;
  late AttorneyAdminCubit cubit;

  setUp(() {
    gateway = _ControllableGateway();
    cubit = AttorneyAdminCubit(gateway);
  });

  tearDown(() async {
    await cubit.close();
  });

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  Future<void> seedLoaded() async {
    final Future<void> load = cubit.load();
    await settle();
    await gateway.completeRead(
      Result<List<Attorney>>.success(<Attorney>[
        _attorney('11111111-1111-4111-8111-111111111111', 'Layla Mansour'),
      ]),
    );
    await load;
    expect(cubit.state.attorneys, isA<ViewSuccess<List<Attorney>>>());
  }

  Future<AppError> seedActionError() async {
    await seedLoaded();
    gateway.writeError = _writeFailed;
    final bool landed = await cubit.create(
      const AttorneyDraft(displayName: 'New Attorney'),
    );
    expect(landed, isFalse);
    expect(cubit.state.actionError, _writeFailed);
    return _writeFailed;
  }

  test('a second load while one is in flight is ignored (dedupe)', () async {
    final Future<void> first = cubit.load();
    await settle();
    expect(gateway.fetchCalls, 1);

    final Future<void> second = cubit.load();
    await settle();
    expect(
      gateway.fetchCalls,
      1,
      reason: 'the in-flight guard drops the second',
    );

    await gateway.completeRead(
      Result<List<Attorney>>.success(<Attorney>[
        _attorney('22222222-2222-4222-8222-222222222222', 'Omar Fahmy'),
      ]),
    );
    await Future.wait(<Future<void>>[first, second]);

    expect(cubit.state.attorneys, isA<ViewSuccess<List<Attorney>>>());
  });

  test(
    'the loading emit does not clear a previously set actionError',
    () async {
      final AppError actionError = await seedActionError();

      final Future<void> load = cubit.load();
      await settle();

      expect(cubit.state.attorneys, isA<ViewLoading<List<Attorney>>>());
      expect(cubit.state.actionError, actionError);

      await gateway.completeRead(
        Result<List<Attorney>>.success(<Attorney>[
          _attorney('33333333-3333-4333-8333-333333333333', 'Nour Adel'),
        ]),
      );
      await load;
    },
  );

  test('an empty success clears the action error', () async {
    await seedActionError();

    final Future<void> load = cubit.load();
    await settle();
    await gateway.completeRead(
      Result<List<Attorney>>.success(const <Attorney>[]),
    );
    await load;

    expect(cubit.state.attorneys, isA<ViewEmpty<List<Attorney>>>());
    expect(cubit.state.actionError, isNull);
  });

  test(
    'a failure maps through viewStateForFailure and preserves the action error',
    () async {
      final AppError actionError = await seedActionError();

      final Future<void> load = cubit.load();
      await settle();
      await gateway.completeRead(const Result<List<Attorney>>.failure(_denied));
      await load;

      expect(
        cubit.state.attorneys,
        viewStateForFailure<List<Attorney>>(_denied),
      );
      expect(cubit.state.attorneys, isA<ViewUnauthorized<List<Attorney>>>());
      expect(cubit.state.actionError, actionError);
    },
  );

  test('the loading emit happens before the fetch resolves, and only when '
      'attorneys is not already ViewLoading', () async {
    final List<ViewState<List<Attorney>>> seen = <ViewState<List<Attorney>>>[];
    final StreamSubscription<AttorneyAdminState> subscription = cubit.stream
        .listen((AttorneyAdminState state) => seen.add(state.attorneys));

    expect(cubit.state, const AttorneyAdminState());
    expect(cubit.state.attorneys, isA<ViewLoading<List<Attorney>>>());

    final Future<void> first = cubit.load();
    await settle();
    expect(
      seen,
      isEmpty,
      reason: 'the initial ViewLoading state is not re-emitted',
    );

    await gateway.completeRead(
      Result<List<Attorney>>.success(<Attorney>[
        _attorney('44444444-4444-4444-8444-444444444444', 'Hana Samir'),
      ]),
    );
    await first;
    expect(seen.single, isA<ViewSuccess<List<Attorney>>>());

    final Future<void> second = cubit.load();
    await settle();
    expect(
      seen.last,
      isA<ViewLoading<List<Attorney>>>(),
      reason: 'a non-loading state flips to loading before the fetch resolves',
    );

    await gateway.completeRead(
      Result<List<Attorney>>.success(<Attorney>[
        _attorney('55555555-5555-4555-8555-555555555555', 'Tarek Nabil'),
      ]),
    );
    await second;
    expect(seen.last, isA<ViewSuccess<List<Attorney>>>());

    await subscription.cancel();
  });

  test(
    'load from an already-loading state emits the same sequence (no redundant '
    'ViewLoading frame)',
    () async {
      final List<AttorneyAdminState> seen = <AttorneyAdminState>[];
      final StreamSubscription<AttorneyAdminState> subscription = cubit.stream
          .listen(seen.add);

      final Future<void> first = cubit.load();
      await settle();
      expect(seen, isEmpty);
      await gateway.completeRead(
        Result<List<Attorney>>.success(<Attorney>[
          _attorney('66666666-6666-4666-8666-666666666666', 'Rana Fouad'),
        ]),
      );
      await first;
      expect(seen, <AttorneyAdminState>[
        _loadedState(
          _attorney('66666666-6666-4666-8666-666666666666', 'Rana Fouad'),
        ),
      ]);

      await subscription.cancel();
    },
  );

  test('after a throwing fetch, a subsequent load is not ignored', () async {
    gateway.throwOnFetch = true;
    await expectLater(cubit.load(), throwsA(isA<StateError>()));
    expect(gateway.fetchCalls, 1);

    gateway.throwOnFetch = false;
    final Future<void> second = cubit.load();
    expect(
      gateway.fetchCalls,
      2,
      reason: 'the in-flight guard must be released after a throw',
    );

    await gateway.completeRead(
      Result<List<Attorney>>.success(<Attorney>[
        _attorney('77777777-7777-4777-8777-777777777777', 'Mona Kamal'),
      ]),
    );
    await second;
    expect(cubit.state.attorneys, isA<ViewSuccess<List<Attorney>>>());
  });
}
