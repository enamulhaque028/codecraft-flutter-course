void printStats(Map<String, List<int>> scores) {
  final averages = <String, double>{};
  for (final entry in scores.entries) {
    final avg = average(entry.value);
    if (avg != null) averages[entry.key] = avg;
  }

  final classAverage = averages.values.reduce((a, b) => a + b) / averages.length;
  final top = averages.entries.reduce((a, b) => a.value >= b.value ? a : b);
  final passed = averages.entries.where((e) => e.value >= 60).map((e) => e.key);

  print('');
  print('Class average: ${classAverage.toStringAsFixed(1)}');
  print('Top student:   ${top.key} (${top.value.toStringAsFixed(1)})');
  print('Passed:        ${passed.join(', ')}');
}
