import 'package:flutter_test/flutter_test.dart';
import 'package:legalhub/data/supabase_seam.dart';

void main() {
  group('search bound-call decision (RED — Fix 4a)', () {
    test('threads the requested page size instead of the 200-row cap', () {
      final BoundTableCall call = SupabaseSeam.buildBoundTableCall(
        'matters',
        'id, title',
        limit: 30,
      );

      expect(call.limit, 30);
      expect(call.table, 'matters');
      expect(call.columns, 'id, title');
    });

    test('threads an ilike column/needle when the caller supplies one', () {
      final BoundTableCall call = SupabaseSeam.buildBoundTableCall(
        'documents',
        'id, title',
        ilikeColumn: 'title',
        ilikeValue: 'demo',
      );

      expect(call.ilikeColumn, 'title');
      expect(call.ilikeValue, 'demo');
      expect(call.limit, isNull);
    });
  });
}
