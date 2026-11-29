class Book {
  String title = 'Untitled';
  String author = 'Unknown';
  int pages = 0;

  void describe() {
    print('$title by $author, $pages pages');
  }

  bool isLong() => pages > 400;

  @override
  String toString() => 'Book: $title';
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

  print(dune);
  print(cosmos);
}
