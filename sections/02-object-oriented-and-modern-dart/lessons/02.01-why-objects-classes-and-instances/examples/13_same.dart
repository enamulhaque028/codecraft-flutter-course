class Book {
  String title = 'Untitled';
}

void main() {
  var a = Book();
  var b = a;
  var c = Book();

  print(identical(a, b));
  print(identical(a, c));
}
