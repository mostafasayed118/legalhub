import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/core/list_read_cache.dart';

void main() {
  group('ListReadCache (RED — Fix 4b)', () {
    test('a repeated read before the TTL is served from cache', () async {
      final ListReadCache<List<String>> cache = ListReadCache<List<String>>();
      int fetches = 0;
      Future<List<String>> fetch() async {
        fetches++;
        return <String>['a'];
      }

      expect(await cache.read('matters', fetch), <String>['a']);
      expect(await cache.read('matters', fetch), <String>['a']);
      expect(fetches, 1);
    });

    test('invalidate forces the next read to re-fetch', () async {
      final ListReadCache<List<String>> cache = ListReadCache<List<String>>();
      int fetches = 0;
      Future<List<String>> fetch() async {
        fetches++;
        return <String>['a$fetches'];
      }

      await cache.read('matters', fetch);
      cache.invalidate('matters');
      expect(await cache.read('matters', fetch), <String>['a2']);
      expect(fetches, 2);
    });

    test('a value rejected by shouldCache is re-fetched next time', () async {
      final ListReadCache<String> cache = ListReadCache<String>();
      int fetches = 0;
      Future<String> fetch() async {
        fetches++;
        return fetches == 1 ? 'error' : 'ok';
      }

      await cache.read(
        'matters',
        fetch,
        shouldCache: (String value) => value != 'error',
      );
      expect(
        await cache.read(
          'matters',
          fetch,
          shouldCache: (String value) => value != 'error',
        ),
        'ok',
      );
      expect(fetches, 2);
    });

    test('an expired entry is re-fetched', () async {
      final ListReadCache<List<String>> cache = ListReadCache<List<String>>(
        ttl: Duration.zero,
      );
      int fetches = 0;
      Future<List<String>> fetch() async {
        fetches++;
        return <String>['a'];
      }

      await cache.read('matters', fetch);
      await cache.read('matters', fetch);
      expect(fetches, 2);
    });
  });
}
