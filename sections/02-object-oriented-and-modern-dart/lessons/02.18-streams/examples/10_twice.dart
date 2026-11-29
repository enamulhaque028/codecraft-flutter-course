Stream<int> countTo(int n) async* {
  for (var i = 1; i <= n; i++) {
    yield i;
  }
}

Future<void> main() async {
  final numbers = countTo(3);
  numbers.listen((n) => print('first listener: $n'));
  numbers.listen((n) => print('second listener: $n'));
}
