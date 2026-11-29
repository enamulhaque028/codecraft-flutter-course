Future<void> main() async {
  final ticks = Stream.periodic(Duration(milliseconds: 300), (i) => i + 1).take(5);

  await for (final tick in ticks) {
    print('Tick $tick');
  }
  print('Stream finished');
}
