mixin A {
  String hello() => 'A';
}

mixin B {
  String hello() => 'B';
}

class C with A, B {}

void main() {
  print(C().hello());
}
