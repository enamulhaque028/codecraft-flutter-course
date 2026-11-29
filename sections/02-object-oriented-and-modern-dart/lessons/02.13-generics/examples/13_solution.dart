Map<K, List<T>> groupBy<T, K>(List<T> items, K Function(T) keyOf) {
  final groups = <K, List<T>>{};
  for (final item in items) {
    groups.putIfAbsent(keyOf(item), () => []).add(item);
  }
  return groups;
}

void main() {
  final words = ['dart', 'flutter', 'app', 'widget', 'code', 'ui'];
  print(groupBy(words, (word) => word.length));
  print(groupBy([1, 2, 3, 4, 5, 6], (n) => n.isEven ? 'even' : 'odd'));
}
