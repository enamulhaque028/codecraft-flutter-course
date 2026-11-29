void main() {
  var scores = [72, 95, 58, 88, 41];

  var total = scores.reduce((a, b) => a + b);
  print('Total: $total');

  var best = scores.reduce((a, b) => a > b ? a : b);
  print('Best: $best');

  var count = scores.fold(0, (sum, s) => s >= 60 ? sum + 1 : sum);
  print('Passed: $count');
}
