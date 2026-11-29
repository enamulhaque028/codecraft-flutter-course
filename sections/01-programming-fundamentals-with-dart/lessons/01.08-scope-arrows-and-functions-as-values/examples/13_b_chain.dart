void main() {
  var numbers = [1, 2, 3, 4, 5, 6];

  var result = numbers
      .where((n) => n.isEven)
      .map((n) => n * n)
      .reduce((a, b) => a + b);

  print(result);
}
