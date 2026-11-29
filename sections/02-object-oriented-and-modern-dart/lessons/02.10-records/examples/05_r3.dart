({int min, int max}) minMax(List<int> numbers) {
  var sorted = [...numbers]..sort();
  return (min: sorted.first, max: sorted.last);
}

void main() {
  var (:min, :max) = minMax([7, 2, 9, 4]);
  print('Range: $min to $max');

  var (name, age) = ('Mia', 29);
  print('$name is $age');
}
