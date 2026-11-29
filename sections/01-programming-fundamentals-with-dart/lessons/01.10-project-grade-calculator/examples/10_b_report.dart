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

String letterGrade(double avg) => switch (avg) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _ => 'F',
    };

void printReport(Map<String, List<int>> scores) {
  print('Name    Average  Grade');
  print('------------------------');
  for (final entry in scores.entries) {
    final avg = average(entry.value);
    final avgText = avg?.toStringAsFixed(1) ?? '-';
    final grade = avg == null ? 'no scores yet' : letterGrade(avg);
    print('${entry.key.padRight(8)}${avgText.padRight(9)}$grade');
  }
}

void main() {
  printReport(scores);
}
