class Cache<K, V> {
  final _store = <K, V>{};
  var hits = 0, misses = 0;

  V get(K key, V Function() load) {
    if (_store.containsKey(key)) {
      hits++;
      return _store[key] as V;
    }
    misses++;
    return _store[key] = load();
  }
}

void main() {
  final covers = Cache<String, String>();
  for (final title in ['Dune', 'Cosmos', 'Dune', 'Dune']) {
    covers.get(title, () => '🖼️ cover of $title');
  }
  print('hits: ${covers.hits}, misses: ${covers.misses}');
}
