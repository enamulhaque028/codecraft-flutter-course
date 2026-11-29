class Animal {
  final String name;
  Animal(this.name);

  String sound() => '...';
}

class Robot implements Animal {
  @override
  String sound() => 'Beep';
}

void main() {
  print(Robot().sound());
}
