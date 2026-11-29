class Box<T> {
  final T value;
  Box(this.value);
}

void main() {
  var title = Box<String>('Dune');
  print(title.value + 10);
}
