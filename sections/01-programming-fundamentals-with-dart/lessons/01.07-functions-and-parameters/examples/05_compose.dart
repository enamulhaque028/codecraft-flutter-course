double toFahrenheit(double celsius) {
  return celsius * 9 / 5 + 32;
}

String describe(double celsius) {
  var f = toFahrenheit(celsius);
  if (celsius >= 30) {
    return '$celsius°C ($f°F): hot!';
  }
  return '$celsius°C ($f°F): comfortable';
}

void main() {
  print(describe(35));
  print(describe(21));
}
