class Thermostat {
  double _target = 21;

  double get target => _target;

  set target(double value) {
    if (value < 10 || value > 30) {
      print('⚠️ $value °C is out of range, keeping $_target °C');
      return;
    }
    _target = value;
  }
}

void main() {
  var home = Thermostat();
  home.target = 24;
  print('Target: ${home.target} °C');

  home.target = 90;
  print('Target: ${home.target} °C');
}
