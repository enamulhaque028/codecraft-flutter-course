Future<int> fetchTemperature(String city) async {
  await Future.delayed(Duration(milliseconds: 700));
  const temps = {'Dhaka': 31, 'London': 12, 'Tokyo': 18};
  final temp = temps[city];
  if (temp == null) throw Exception('Unknown city: $city');
  return temp;
}

Future<void> main() async {
  final watch = Stopwatch()..start();
  final cities = ['Dhaka', 'London', 'Tokyo'];
  final temps = await Future.wait(cities.map(fetchTemperature));

  for (var i = 0; i < cities.length; i++) {
    print('${cities[i]}: ${temps[i]} °C');
  }
  print('Loaded in ${(watch.elapsedMilliseconds / 1000).toStringAsFixed(1)} s');

  try {
    await fetchTemperature('Atlantis');
  } catch (e) {
    print('❌ $e');
  }
}
