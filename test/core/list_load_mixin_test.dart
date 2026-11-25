import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/app_error.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/list_load_mixin.dart';
import 'package:legalhub/core/state/view_state.dart';

class _TestState extends Equatable {
  const _TestState(this.items);

  final ViewState<List<String>> items;

  _TestState copyWith(ViewState<List<String>>? items) =>
      _TestState(items ?? this.items);

  @override
  List<Object?> get props => <Object?>[items];
}

class _TestCubit extends Cubit<_TestState>
    with ListLoadMixin<String, _TestState> {
  _TestCubit({ViewState<List<String>>? initial})
    : super(_TestState(initial ?? const ViewLoading<List<String>>()));

  Future<Result<List<String>>> Function()? _fetch;

  void useFetch(Future<Result<List<String>>> Function() fetch) =>
      _fetch = fetch;

  @override
  ViewState<List<String>> viewOf(_TestState state) => state.items;

  @override
  _TestState withView(_TestState state, ViewState<List<String>> view) =>
      state.copyWith(view);

  Future<void> load() => loadList(fetch: _fetch!);

  void Function()? _onSettled;

  void useOnSettled(void Function() callback) => _onSettled = callback;

  Future<void> loadWithSettled() =>
      loadList(fetch: _fetch!, onSettled: _onSettled);

  Future<void> loadDeduped() => loadList(
    fetch: _fetch!,
    dedupeInFlight: true,
    onSettled: _onSettled,
  );
}

void main() {
  group('ListLoadMixin (RED — Fix 3)', () {
    test('does not re-emit loading when already loading', () async {
      final Completer<Result<List<String>>> gate =
          Completer<Result<List<String>>>();
      final _TestCubit cubit = _TestCubit();
      cubit.useFetch(() => gate.future);
      addTearDown(cubit.close);

      final ViewState<List<String>> before = cubit.state.items;
      final Future<void> pending = cubit.load();
      final Future<void> second = cubit.load();
      expect(cubit.state.items, same(before));

      gate.complete(const Success<List<String>>(<String>[]));
      await pending;
      await second;
    });

    test('a stale response from an older request is ignored', () async {
      final Completer<Result<List<String>>> oldRequest =
          Completer<Result<List<String>>>();
      final Completer<Result<List<String>>> newRequest =
          Completer<Result<List<String>>>();
      final _TestCubit cubit = _TestCubit();
      int call = 0;
      cubit.useFetch(() => call++ == 0 ? oldRequest.future : newRequest.future);
      addTearDown(cubit.close);

      final Future<void> first = cubit.load();
      final Future<void> second = cubit.load();
      oldRequest.complete(const Success<List<String>>(<String>['stale']));
      await first;
      newRequest.complete(const Success<List<String>>(<String>['fresh']));
      await second;

      expect(cubit.state.items, isA<ViewSuccess<List<String>>>());
      expect((cubit.state.items as ViewSuccess<List<String>>).data, <String>[
        'fresh',
      ]);
    });

    test('a response after close is ignored', () async {
      final Completer<Result<List<String>>> gate =
          Completer<Result<List<String>>>();
      final _TestCubit cubit = _TestCubit();
      cubit.useFetch(() => gate.future);
      final Future<void> pending = cubit.load();
      await cubit.close();

      gate.complete(const Success<List<String>>(<String>['late']));
      await pending;
      expect(cubit.state.items, isA<ViewLoading<List<String>>>());
    });

    test('an empty success emits ViewEmpty', () async {
      final _TestCubit cubit = _TestCubit();
      cubit.useFetch(() async => const Success<List<String>>(<String>[]));
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.items, isA<ViewEmpty<List<String>>>());
    });

    test('a populated success emits ViewSuccess', () async {
      final _TestCubit cubit = _TestCubit();
      cubit.useFetch(() async => const Success<List<String>>(<String>['a']));
      addTearDown(cubit.close);

      await cubit.load();

      expect((cubit.state.items as ViewSuccess<List<String>>).data, <String>[
        'a',
      ]);
    });

    test('dedupeInFlight ignores a second load while one is running', () async {
      final Completer<Result<List<String>>> gate =
          Completer<Result<List<String>>>();
      final _TestCubit cubit = _TestCubit();
      int calls = 0;
      cubit.useFetch(() {
        calls++;
        return gate.future;
      });
      addTearDown(cubit.close);

      final Future<void> first = cubit.loadDeduped();
      await cubit.loadDeduped();
      expect(calls, 1);
      gate.complete(const Success<List<String>>(<String>['a']));
      await first;

      await cubit.loadDeduped();
      expect(calls, 2);
    });

    test('onSettled runs once for a fresh response, not a stale one', () async {
      final Completer<Result<List<String>>> oldRequest =
          Completer<Result<List<String>>>();
      final Completer<Result<List<String>>> newRequest =
          Completer<Result<List<String>>>();
      final _TestCubit cubit = _TestCubit();
      int call = 0;
      cubit.useFetch(() => call++ == 0 ? oldRequest.future : newRequest.future);
      int settled = 0;
      cubit.useOnSettled(() => settled++);
      addTearDown(cubit.close);

      final Future<void> first = cubit.loadWithSettled();
      final Future<void> second = cubit.loadWithSettled();
      oldRequest.complete(const Success<List<String>>(<String>['stale']));
      await first;
      newRequest.complete(const Success<List<String>>(<String>['fresh']));
      await second;

      expect(settled, 1);
    });

    test('a denial emits the typed ViewUnauthorized arm', () async {
      final _TestCubit cubit = _TestCubit();
      cubit.useFetch(
        () async => const Failure<List<String>>(
          AppError(
            code: 'denied',
            userMessage: 'denied',
            kind: AppErrorKind.denied,
          ),
        ),
      );
      addTearDown(cubit.close);

      await cubit.load();

      expect(cubit.state.items, isA<ViewUnauthorized<List<String>>>());
    });
  });
}
