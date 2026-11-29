Stream<double> temperatures() async* {
  for (final t in [24.5, 29.0, 31.5, 27.0, 33.0]) {
    await Future.delayed(Duration(milliseconds: 200));
    yield t;
  }
}

Future<void> main() async {
  final alerts = temperatures()
      .where((t) => t > 30)
      .map((t) => '🔥 Heat alert: $t °C');

  await for (final alert in alerts) {
    print(alert);
  }
}
