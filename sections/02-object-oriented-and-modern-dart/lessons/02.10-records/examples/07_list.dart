void main() {
  var scores = [('Mia', 92), ('Omar', 78), ('Ava', 85)];
  scores.sort((a, b) => b.$2.compareTo(a.$2));

  for (var (name, score) in scores) {
    print('$name: $score');
  }
}
