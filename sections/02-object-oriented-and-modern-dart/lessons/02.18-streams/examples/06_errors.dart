Stream<int> readings() async* {
  yield 21;
  yield 22;
  throw Exception('Sensor disconnected');
}

Future<void> main() async {
  try {
    await for (final reading in readings()) {
      print('Reading: $reading °C');
    }
  } catch (e) {
    print('❌ $e');
  }
}
