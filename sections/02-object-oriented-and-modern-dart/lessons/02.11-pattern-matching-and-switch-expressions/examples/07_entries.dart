void main() {
  var stock = {'apples': 3, 'pears': 0, 'kiwis': 12};

  for (var MapEntry(key: fruit, value: count) in stock.entries) {
    switch (count) {
      case 0:
        print('$fruit: sold out ❌');
      case < 5:
        print('$fruit: only $count left');
      default:
        print('$fruit: plenty');
    }
  }
}
