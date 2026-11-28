import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/features/library/presentation/library_highlights_cubit.dart';

import '../../support/library_user_data_stub.dart';

void main() {
  group('LibraryHighlightsCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final StubLibraryUserDataGateway gateway = StubLibraryUserDataGateway();
      final LibraryHighlightsCubit cubit = LibraryHighlightsCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.listHighlightCalls, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final StubLibraryUserDataGateway gateway = StubLibraryUserDataGateway();
      final LibraryHighlightsCubit cubit = LibraryHighlightsCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.listHighlightCalls, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.listHighlightCalls, 2);
    });
  });
}
