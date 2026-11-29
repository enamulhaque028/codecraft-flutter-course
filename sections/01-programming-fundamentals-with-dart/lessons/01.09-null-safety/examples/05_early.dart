String greet(String? name) {
  if (name == null) {
    return 'Hello, stranger!';
  }
  return 'Hello, ${name.toUpperCase()}!';
}

void main() {
  print(greet(null));
  print(greet('mia'));
}
