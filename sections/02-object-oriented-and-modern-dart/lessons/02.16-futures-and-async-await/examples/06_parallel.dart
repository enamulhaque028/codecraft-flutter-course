Future<String> slow(String name, int ms) async {
  await Future.delayed(Duration(milliseconds: ms));
  return name;
}

String seconds(Stopwatch w) => (w.elapsedMilliseconds / 1000).toStringAsFixed(1);

Future<void> main() async {
  final watch = Stopwatch()..start();
  await slow('books', 1000);
  await slow('reviews', 1000);
  print('One after another: ${seconds(watch)} s');

  watch.reset();
  final both = await Future.wait([slow('books', 1000), slow('reviews', 1000)]);
  print('Together: ${seconds(watch)} s → $both');

  watch.reset();
  final (books, reviews) = await (slow('books', 1000), slow('reviews', 1000)).wait;
  print('As a record: ${seconds(watch)} s → $books, $reviews');
}
