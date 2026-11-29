late String greeting;

void setUp(String name) {
  greeting = 'Welcome, $name!';
}

void main() {
  setUp('Lena');
  print(greeting);
}
