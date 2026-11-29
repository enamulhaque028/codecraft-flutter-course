Future<void> main() async {
  print('1');
  final future = Future(() => print('2'));
  print('3');
  await future;
  print('4');
}
