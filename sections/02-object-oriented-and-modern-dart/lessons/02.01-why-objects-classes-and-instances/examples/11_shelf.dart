class Book {
  String title = 'Untitled';
  int pages = 0;

  bool isLong() => pages > 400;
}

void main() {
  var shelf = [
    Book()..title = 'Dune'..pages = 412,
    Book()..title = 'Cosmos'..pages = 365,
    Book()..title = 'The Hobbit'..pages = 310,
  ];

  for (var book in shelf) {
    print('${book.title}: ${book.pages} pages');
  }

  var long = shelf.where((b) => b.isLong()).length;
  print('Long books: $long');
}
