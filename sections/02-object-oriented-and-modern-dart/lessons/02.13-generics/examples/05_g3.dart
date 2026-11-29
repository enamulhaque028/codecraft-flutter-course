T firstOr<T>(List<T> items, T fallback) =>
    items.isEmpty ? fallback : items.first;

double average<T extends num>(List<T> values) =>
    values.fold<double>(0, (sum, v) => sum + v) / values.length;

void main() {
  print(firstOr(['Dune', 'Cosmos'], 'none'));
  print(firstOr(<int>[], 0));

  var name = firstOr(['Mia'], '');
  print(name.length);

  print(average([1, 2, 3, 4]));
  print(average([2.5, 3.5]));
}
