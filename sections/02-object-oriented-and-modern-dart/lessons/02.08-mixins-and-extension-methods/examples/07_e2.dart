extension on int {
  Duration get minutes => Duration(minutes: this);
  Duration get seconds => Duration(seconds: this);
}

extension Average on Iterable<num> {
  double get average => isEmpty ? 0 : fold<num>(0, (a, b) => a + b) / length;
}

void main() {
  var timer = 5.minutes + 30.seconds;
  print(timer);
  print([80, 92, 75].average.toStringAsFixed(1));
}
