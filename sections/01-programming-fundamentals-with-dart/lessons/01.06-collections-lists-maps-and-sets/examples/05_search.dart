void main() {
  var scores = [72, 95, 58, 88];

  print(scores.contains(95));
  print(scores.indexOf(58));

  scores.sort();
  print(scores);
  print(scores.reversed.toList());
}
