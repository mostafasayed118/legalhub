import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/core/pagination.dart';
import 'package:legalhub/features/documents/domain/document.dart';
import 'package:legalhub/features/documents/domain/document_gateway.dart';
import 'package:legalhub/features/documents/presentation/document_cubit.dart';

class _SpyDocumentGateway implements DocumentGateway {
  int fetches = 0;

  @override
  Future<Result<List<Document>>> fetchDocuments({String? matterId}) async {
    fetches++;
    return const Success<List<Document>>(<Document>[]);
  }

  @override
  Future<Result<List<Document>>> searchDocuments(
    String query, {
    int limit = kSearchPageSize,
  }) {
    throw UnimplementedError('search reads are outside the list cache');
  }
}

void main() {
  group('DocumentCubit list cache (RED — Fix 4b master)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyDocumentGateway gateway = _SpyDocumentGateway();
      final DocumentCubit cubit = DocumentCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyDocumentGateway gateway = _SpyDocumentGateway();
      final DocumentCubit cubit = DocumentCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
