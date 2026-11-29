final Map<String, List<int>> scores = {
  'Ava': [92, 88, 95, 90],
  'Ben': [75, 68, 80, 72],
  'Chloe': [58, 62, 49, 55],
  'Dan': [85, 91, 78, 88],
  'Ella': [],
};

double? average(List<int> marks) {
  if (marks.isEmpty) return null;
  final total = marks.reduce((a, b) => a + b);
  return total / marks.length;
}

void main() {
  for (final entry in scores.entries) {
    final avg = average(entry.value);
    print('${entry.key}: ${avg ?? 'no scores yet'}');
  }
}
