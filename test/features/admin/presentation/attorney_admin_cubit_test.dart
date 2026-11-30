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

/// Resolves reads immediately and counts them, so a cache hit is provable as
/// an unchanged [fetches] count (the cache tests' spy shape).
class _CountingGateway implements AttorneyAdminGateway {
  _CountingGateway({this.rows = const <Attorney>[]});

  final List<Attorney> rows;
  int fetches = 0;
  AppError? readError;
  AppError? writeError;

  @override
  Future<Result<List<Attorney>>> fetchAll() async {
    fetches += 1;
    final AppError? error = readError;
    return error == null
        ? Result<List<Attorney>>.success(rows)
        : Result<List<Attorney>>.failure(error);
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
      final _CountingGateway spy = _CountingGateway(
        rows: <Attorney>[
          _attorney('33333333-3333-4333-8333-333333333333', 'Nour Adel'),
        ],
      );
      final AttorneyAdminCubit subject = AttorneyAdminCubit(spy);
      addTearDown(subject.close);

      await subject.load();
      spy.writeError = _writeFailed;
      await subject.create(const AttorneyDraft(displayName: 'New Attorney'));
      expect(subject.state.actionError, _writeFailed);

      final List<AttorneyAdminState> seen = <AttorneyAdminState>[];
      final StreamSubscription<AttorneyAdminState> subscription = subject.stream
          .listen(seen.add);
      await subject.load();
      await subscription.cancel();

      expect(spy.fetches, 1, reason: 'the second load is served from cache');
      final AttorneyAdminState loading = seen.firstWhere(
        (AttorneyAdminState state) =>
            state.attorneys is ViewLoading<List<Attorney>>,
      );
      expect(loading.actionError, _writeFailed);
    },
  );

  test('an empty success clears the action error', () async {
    final _CountingGateway spy = _CountingGateway();
    final AttorneyAdminCubit subject = AttorneyAdminCubit(spy);
    addTearDown(subject.close);

    await subject.load();
    expect(subject.state.attorneys, isA<ViewEmpty<List<Attorney>>>());

    spy.writeError = _writeFailed;
    await subject.create(const AttorneyDraft(displayName: 'New Attorney'));
    expect(subject.state.actionError, _writeFailed);

    await subject.load();
    expect(spy.fetches, 1, reason: 'the cached empty success is served');
    expect(subject.state.attorneys, isA<ViewEmpty<List<Attorney>>>());
    expect(subject.state.actionError, isNull);
  });

  test(
    'a failure maps through viewStateForFailure and preserves the action error',
    () async {
      final _CountingGateway spy = _CountingGateway(
        rows: <Attorney>[
          _attorney('33333333-3333-4333-8333-333333333333', 'Nour Adel'),
        ],
      );
      final AttorneyAdminCubit subject = AttorneyAdminCubit(spy);
      addTearDown(subject.close);

      spy.writeError = _writeFailed;
      await subject.create(const AttorneyDraft(displayName: 'New Attorney'));
      expect(subject.state.actionError, _writeFailed);

      spy.writeError = null;
      spy.readError = _denied;
      await subject.load();

      expect(
        subject.state.attorneys,
        viewStateForFailure<List<Attorney>>(_denied),
      );
      expect(subject.state.attorneys, isA<ViewUnauthorized<List<Attorney>>>());
      expect(subject.state.actionError, _writeFailed);

      // A failed page is never cached: the next success is fetched once and
      // then served from memory.
      spy.readError = null;
      await subject.load();
      await subject.load();
      expect(spy.fetches, 2);
    },
  );

  test('the loading emit happens before the fetch resolves, and only when '
      'attorneys is not already ViewLoading', () async {
    final _CountingGateway spy = _CountingGateway(
      rows: <Attorney>[
        _attorney('44444444-4444-4444-8444-444444444444', 'Hana Samir'),
      ],
    );
    final AttorneyAdminCubit subject = AttorneyAdminCubit(spy);
    addTearDown(subject.close);
    final List<ViewState<List<Attorney>>> seen = <ViewState<List<Attorney>>>[];
    final StreamSubscription<AttorneyAdminState> subscription = subject.stream
        .listen((AttorneyAdminState state) => seen.add(state.attorneys));

    expect(subject.state.attorneys, isA<ViewLoading<List<Attorney>>>());

    await subject.load();
    await settle();
    expect(seen.length, 1, reason: 'the initial ViewLoading is not re-emitted');
    expect(seen.single, isA<ViewSuccess<List<Attorney>>>());

    await subject.load();
    await settle();
    expect(spy.fetches, 1, reason: 'the second load is served from cache');
    expect(seen.length, 3);
    expect(seen[1], isA<ViewLoading<List<Attorney>>>());
    expect(seen[2], isA<ViewSuccess<List<Attorney>>>());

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
