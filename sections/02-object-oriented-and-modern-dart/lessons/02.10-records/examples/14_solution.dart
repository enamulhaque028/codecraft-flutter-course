({double min, double max, double average}) stats(List<double> values) {
  var sorted = [...values]..sort();
  var total = values.fold<double>(0, (sum, v) => sum + v);
  return (min: sorted.first, max: sorted.last, average: total / values.length);
}

void main() {
  var temps = [21.5, 25.0, 19.0, 23.5];
  var (:min, :max, :average) = stats(temps);
  print('Min $min, max $max, average ${average.toStringAsFixed(1)}');
}
