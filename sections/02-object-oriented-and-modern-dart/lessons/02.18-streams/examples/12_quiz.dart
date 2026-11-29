Stream<int> numbers() async* {
  yield 1;
  yield 2;
  yield 3;
}

Future<void> main() async {
  final total = await numbers().map((n) => n * 2).fold<int>(0, (a, b) => a + b);
  print(total);
}
