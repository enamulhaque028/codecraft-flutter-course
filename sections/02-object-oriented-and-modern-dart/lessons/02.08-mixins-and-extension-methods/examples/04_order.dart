mixin Polite {
  String greet() => 'Good morning';
}

mixin Casual {
  String greet() => 'Hey!';
}

class Butler with Casual, Polite {}

class Friend with Polite, Casual {}

void main() {
  print(Butler().greet());
  print(Friend().greet());
}
