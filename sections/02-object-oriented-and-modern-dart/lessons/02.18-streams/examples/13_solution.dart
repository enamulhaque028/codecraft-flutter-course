Stream<int> download() async* {
  for (var percent = 0; percent <= 100; percent += 25) {
    await Future.delayed(Duration(milliseconds: 300));
    yield percent;
  }
}

Future<void> main() async {
  await for (final p in download()) {
    final bar = '█' * (p ~/ 10) + '░' * (10 - p ~/ 10);
    print('$bar $p%');
  }
  print('✅ Download complete');
}
