Stream<int> countdown(int from) async* {
  for (var i = from; i > 0; i--) {
    await Future.delayed(Duration(milliseconds: 400));
    yield i;
  }
}

Future<void> main() async {
  await for (final n in countdown(3)) {
    print('$n...');
  }
  print('🚀 Liftoff!');
}
