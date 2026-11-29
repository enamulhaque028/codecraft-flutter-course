void main() {
  var prices = [12.5, 3.0, 8.75, 20.0];
  prices.sort();
  print(prices);

  var names = ['mia', 'Omar', 'ava', 'Ben'];
  names.sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
  print(names);

  var books = [('Dune', 412), ('Cosmos', 365), ('SPQR', 608)];
  var byPages = [...books]..sort((a, b) => b.$2.compareTo(a.$2));
  print(byPages.first);
  print(books.first);
}
