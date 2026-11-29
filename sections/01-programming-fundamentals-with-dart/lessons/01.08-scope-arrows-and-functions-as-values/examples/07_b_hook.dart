void main() {
  var prices = [4.0, 10.0, 2.5];
  var withTax = prices.map((p) => p * 1.2).toList();
  print(withTax);
}
