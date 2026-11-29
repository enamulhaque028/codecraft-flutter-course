class Book {
  String title = 'Untitled';
  String author = 'Unknown';
  int pages = 0;

  void describe() {
    print('$title by $author, $pages pages');
  }

  bool isLong() => pages > 400;
}

void main() {
  var book = Book();
  book.title = 'Dune';
  book.describe();
}
