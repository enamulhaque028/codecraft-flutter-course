class Box<T> {
  final T value;
  Box(this.value);

  @override
  String toString() => 'Box($value)';
}

void main() {
  var title = Box<String>('Dune');
  var pages = Box(412);

  print(title);
  print(pages.value + 10);
  print(title.value.toUpperCase());
}
