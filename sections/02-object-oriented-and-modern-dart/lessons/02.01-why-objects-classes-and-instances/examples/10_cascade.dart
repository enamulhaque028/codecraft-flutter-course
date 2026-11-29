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
  var dune = Book()
    ..title = 'Dune'
    ..author = 'Frank Herbert'
    ..pages = 412;

  dune.describe();
}
