void main() {
  var prices = [4.0, 12.5, 8.0, 30.0, 2.0];

  var total = prices
      .where((p) => p < 10)
      .map((p) => p * 1.1)
      .reduce((a, b) => a + b);

  print(total.toStringAsFixed(2));
}
