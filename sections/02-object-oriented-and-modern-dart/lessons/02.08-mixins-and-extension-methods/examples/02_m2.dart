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

mixin Talker on Animal {
  void talk() => print('🗣️ Hi, I am $name');
}

class Parrot extends Animal with Flyer, Talker {
  Parrot() : super('Parrot');
}

void main() {
  var parrot = Parrot();
  parrot.fly();
  parrot.talk();
}
