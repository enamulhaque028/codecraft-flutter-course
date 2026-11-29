mixin Swimmer {
  void swim() => print('🌊 $runtimeType is swimming');
}

mixin Flyer {
  void fly() => print('🕊️ $runtimeType is flying');
}

class Animal {
  final String name;
  Animal(this.name);
}

class Duck extends Animal with Swimmer, Flyer {
  Duck() : super('Duck');
}

class Fish extends Animal with Swimmer {
  Fish() : super('Fish');
}

class Plane with Flyer {}

void main() {
  var duck = Duck();
  duck.swim();
  duck.fly();
  Fish().swim();
  Plane().fly();
}
