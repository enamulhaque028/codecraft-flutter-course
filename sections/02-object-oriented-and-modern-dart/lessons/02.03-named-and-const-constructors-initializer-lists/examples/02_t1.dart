class Temperature {
  final double celsius;

  Temperature(this.celsius);

  Temperature.fromFahrenheit(double fahrenheit)
      : celsius = (fahrenheit - 32) * 5 / 9;

  @override
  String toString() => '${celsius.toStringAsFixed(1)} °C';
}

void main() {
  var room = Temperature(21);
  var oven = Temperature.fromFahrenheit(356);
  print(room);
  print(oven);
}
