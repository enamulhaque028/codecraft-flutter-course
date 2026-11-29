void main() {
  var stock = {'Dune': 3, 'Cosmos': 0};
  stock['SPQR'] = 5;
  stock.update('Dune', (count) => count - 1);
  stock.putIfAbsent('Cosmos', () => 10);
  stock.putIfAbsent('Foundation', () => 2);
  print(stock);

  var available = Map.fromEntries(stock.entries.where((e) => e.value > 0));
  print(available.keys);
}
