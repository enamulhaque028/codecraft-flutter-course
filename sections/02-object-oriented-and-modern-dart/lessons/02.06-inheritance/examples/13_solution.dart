class Vehicle {
  final String name;
  final int wheels;

  Vehicle(this.name, this.wheels);

  void describe() => print('$name has $wheels wheels');
}

class Car extends Vehicle {
  final int doors;

  Car(String name, this.doors) : super(name, 4);

  @override
  void describe() {
    super.describe();
    print('  and $doors doors');
  }
}

class Bike extends Vehicle {
  final bool hasBell;

  Bike(String name, {this.hasBell = true}) : super(name, 2);

  @override
  void describe() {
    super.describe();
    if (hasBell) print('  ring ring! 🔔');
  }
}

void main() {
  final garage = <Vehicle>[Car('Family car', 5), Bike('City bike'), Bike('Race bike', hasBell: false)];
  for (final vehicle in garage) {
    vehicle.describe();
  }
}
