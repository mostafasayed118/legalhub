/// A short-TTL cache for one list-read family (audit Fix 4b).
///
/// Callers key entries by the full read identity (family + filters) and call
/// [invalidate] after every write that can change that list. The TTL bounds
/// staleness from writes made elsewhere (another actor or device).
class ListReadCache<T> {
  ListReadCache({this.ttl = const Duration(seconds: 45)});

  final Duration ttl;
  final Map<String, _ListReadEntry<T>> _entries = <String, _ListReadEntry<T>>{};

  Future<T> read(
    String key,
    Future<T> Function() fetch, {
    bool Function(T value)? shouldCache,
  }) async {
    final _ListReadEntry<T>? cached = _entries[key];
    if (cached != null && DateTime.now().difference(cached.at) < ttl) {
      return cached.value;
    }
    final T value = await fetch();
    if (shouldCache == null || shouldCache(value)) {
      _entries[key] = _ListReadEntry<T>(value, DateTime.now());
    }
    return value;
  }

  void invalidate(String key) => _entries.remove(key);

  void invalidateAll() => _entries.clear();
}

class _ListReadEntry<T> {
  const _ListReadEntry(this.value, this.at);

  final T value;
  final DateTime at;
}
