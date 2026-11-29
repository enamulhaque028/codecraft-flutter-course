void main() {
  var scores = [72, 95, 58, 88, 41];

  var passed = scores.where((s) => s >= 60).toList();
  print(passed);

  print(scores.any((s) => s > 90));
  print(scores.every((s) => s > 50));
}
