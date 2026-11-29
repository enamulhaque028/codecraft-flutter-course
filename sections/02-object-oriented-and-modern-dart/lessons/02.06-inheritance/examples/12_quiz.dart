class Animal {
  String sound() => '...';
}

class Dog extends Animal {
  @override
  String sound() => 'Woof';
}

void main() {
  Animal pet = Dog();
  print(pet.sound());
}
