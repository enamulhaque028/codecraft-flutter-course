class Book {
  String title = 'Untitled';
  String author = 'Unknown';
  int pages = 0;
}

void main() {
  var dune = Book();
  dune.title = 'Dune';
  dune.author = 'Frank Herbert';
  dune.pages = 412;

  print('${dune.title} by ${dune.author}');
}
