void main() {
  var scores = [72, 95, 58, 88, 64];

  print(scores.any((s) => s < 60));
  print(scores.every((s) => s > 50));
  print(scores.firstWhere((s) => s > 90));
  print(scores.firstWhere((s) => s > 100, orElse: () => -1));
  print(scores.take(2).toList());
  print(scores.skip(3).toList());
  print(scores.fold<int>(0, (sum, s) => sum + s));
}
