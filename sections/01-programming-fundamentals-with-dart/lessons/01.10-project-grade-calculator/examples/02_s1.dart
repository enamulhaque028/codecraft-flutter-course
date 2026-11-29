final Map<String, List<int>> scores = {
  'Ava': [92, 88, 95, 90],
  'Ben': [75, 68, 80, 72],
  'Chloe': [58, 62, 49, 55],
  'Dan': [85, 91, 78, 88],
  'Ella': [],
};

void main() {
  print('${scores.length} students');
  print(scores['Ava']);
}
