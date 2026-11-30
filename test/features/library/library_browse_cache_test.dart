import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/errors/result.dart';
import 'package:legalhub/features/library/domain/legal_article_detail.dart';
import 'package:legalhub/features/library/domain/legal_document.dart';
import 'package:legalhub/features/library/domain/legal_document_detail.dart';
import 'package:legalhub/features/library/domain/legal_enums.dart';
import 'package:legalhub/features/library/domain/legal_search_hit.dart';
import 'package:legalhub/features/library/domain/library_gateway.dart';
import 'package:legalhub/features/library/presentation/library_browse_cubit.dart';

class _SpyLibraryGateway implements LibraryGateway {
  int fetches = 0;

  @override
  Future<Result<List<LegalDocument>>> listDocuments({
    LegalCategory? category,
    int limit = 50,
    int offset = 0,
  }) async {
    fetches++;
    return const Success<List<LegalDocument>>(<LegalDocument>[]);
  }

  @override
  Future<Result<LegalDocumentDetail>> getDocument(String id) {
    throw UnimplementedError(
      'document detail reads are outside the list cache',
    );
  }

  @override
  Future<Result<LegalArticleDetail>> getArticle(String id) {
    throw UnimplementedError('article detail reads are outside the list cache');
  }

  @override
  Future<Result<List<LegalSearchHit>>> search({
    required String query,
    LegalCategory? category,
    int limit = 20,
    int offset = 0,
  }) {
    throw UnimplementedError('search reads are outside the list cache');
  }
}

void main() {
  group('LibraryBrowseCubit list cache (RED — Fix 4b)', () {
    test('re-navigation serves the list from the short-TTL cache', () async {
      final _SpyLibraryGateway gateway = _SpyLibraryGateway();
      final LibraryBrowseCubit cubit = LibraryBrowseCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      await cubit.load();

      expect(gateway.fetches, 1);
    });

    test('direct invalidation forces the next load to re-read', () async {
      final _SpyLibraryGateway gateway = _SpyLibraryGateway();
      final LibraryBrowseCubit cubit = LibraryBrowseCubit(gateway);
      addTearDown(cubit.close);

      await cubit.load();
      expect(gateway.fetches, 1);

      cubit.listCache!.invalidateAll();
      await cubit.load();

      expect(gateway.fetches, 2);
    });
  });
}
