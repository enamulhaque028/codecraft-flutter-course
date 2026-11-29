void main() {
  var stock = {'apples': 12, 'bananas': 0, 'cherries': 30};

  print(stock.containsKey('bananas'));
  print(stock.keys);
  print(stock.values);

  stock['apples'] = stock['apples']! - 2;
  print(stock['apples']);
}
