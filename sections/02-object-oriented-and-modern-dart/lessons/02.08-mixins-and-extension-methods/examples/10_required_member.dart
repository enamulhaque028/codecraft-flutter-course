mixin Greeter {
  String get name;

  void greet() => print('👋 Hello, I am $name');
}

class Robot with Greeter {
  @override
  final String name = 'R2';
}

class Person with Greeter {
  @override
  final String name;
  Person(this.name);
}

void main() {
  Robot().greet();
  Person('Mia').greet();
}
