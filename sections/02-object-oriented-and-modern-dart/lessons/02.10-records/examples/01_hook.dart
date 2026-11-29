List<int> minMax(List<int> numbers) {
  var sorted = [...numbers]..sort();
  return [sorted.first, sorted.last];
}

void main() {
  var result = minMax([7, 2, 9, 4]);
  print('Lowest: ${result[0]}, highest: ${result[1]}');
  print(result[2]);
}
