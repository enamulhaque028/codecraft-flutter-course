String greet(String name, [String greeting = 'Hello']) {
  return '$greeting, $name!';
}

void main() {
  print(greet('Lena'));
  print(greet('Lena', 'Good morning'));
}
