(int, int) minMax(List<int> numbers) {
  var sorted = [...numbers]..sort();
  return (sorted.first, sorted.last);
}

void main() {
  var result = minMax([7, 2, 9, 4]);
  print(result);
  print('Lowest: ${result.$1}, highest: ${result.$2}');
}
