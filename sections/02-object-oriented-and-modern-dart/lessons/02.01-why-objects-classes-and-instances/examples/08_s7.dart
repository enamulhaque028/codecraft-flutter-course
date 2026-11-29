class Book {
  String title = 'Untitled';
  String author = 'Unknown';
  int pages = 0;

  void describe() {
    print('$title by $author, $pages pages');
  }

  bool isLong() => pages > 400;

  void rename(String title) {
    this.title = title;
  }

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

  dune.rename('Dune Messiah');
  print(dune);
}
