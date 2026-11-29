class Book {
  String title = 'Untitled';
}

void main() {
  var a = Book();
  var b = a;
  b.title = 'Dune';
  print(a.title);
}
