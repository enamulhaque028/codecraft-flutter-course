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

  var cosmos = Book();
  cosmos.title = 'Cosmos';
  cosmos.author = 'Carl Sagan';
  cosmos.pages = 365;

  print('${dune.title} by ${dune.author}');
  print('${cosmos.title} by ${cosmos.author}');
}
