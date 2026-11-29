void main() {
  var a = [1, 2, 3];
  var b = [1, 2, 3];
  print(a == b);

  bool sameItems(List<int> x, List<int> y) =>
      x.length == y.length && Iterable.generate(x.length).every((i) => x[i] == y[i]);
  print(sameItems(a, b));

  print({1, 2, 3}.containsAll({3, 1}));
}
