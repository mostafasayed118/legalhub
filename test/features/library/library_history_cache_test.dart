import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/library/domain/reading_history_entry.dart';
import 'package:legalhub/features/library/presentation/library_history_cubit.dart';

import '../../support/library_user_data_stub.dart';

class _SpyHistoryGateway extends StubLibraryUserDataGateway {
  _SpyHistoryGateway()
    : super(
        history: Success<List<ReadingHistoryEntry>>(<ReadingHistoryEntry>[
          _row('1'),
        ]),
      );

  int historyCalls = 0;

  @override
  Future<Result<List<ReadingHistoryEntry>>> listHistory({
    int limit = 50,
    int offset = 0,
  }) {
    historyCalls++;
    return super.listHistory(limit: limit, offset: offset);
  }
}

ReadingHistoryEntry _row(String id) => ReadingHistoryEntry(
  id: id,
  articleId: 'art-$id',
  documentId: 'doc-1',
  documentTitleAr: 'عنوان',
  articleNumber: '1',
  lastReadAt: DateTime.utc(2026, 11, 16),
  readCount: 1,
  articleSample: true,
  documentSample: true,
);

void main() {
  group('LibraryHistoryCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyHistoryGateway gateway = _SpyHistoryGateway();
      final LibraryHistoryCubit cubit = LibraryHistoryCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.historyCalls, 1);
    });

    test(
      'clearing history invalidates the cache and the next load re-reads',
      () async {
        final _SpyHistoryGateway gateway = _SpyHistoryGateway();
        final LibraryHistoryCubit cubit = LibraryHistoryCubit(gateway);
        addTearDown(cubit.close);

        await cubit.load();
        expect(gateway.historyCalls, 1);

        await cubit.clear();
        expect(gateway.clearCalls, 1);

        await cubit.load();
        expect(gateway.historyCalls, 2);
      },
    );
  });
}
