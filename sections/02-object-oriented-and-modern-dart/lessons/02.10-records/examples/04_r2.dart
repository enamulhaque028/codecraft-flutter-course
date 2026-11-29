({int min, int max}) minMax(List<int> numbers) {
  var sorted = [...numbers]..sort();
  return (min: sorted.first, max: sorted.last);
}

void main() {
  var result = minMax([7, 2, 9, 4]);
  print(result);
  print('Spread: ${result.max - result.min}');
}
