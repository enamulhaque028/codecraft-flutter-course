class Book {
  final String title;
  final String author;
  final int pages;
  final String? subtitle;
  bool isBorrowed;

  Book({
    required this.title,
    required this.author,
    this.pages = 0,
    this.subtitle,
    this.isBorrowed = false,
  });

  void describe() {
    var sub = subtitle == null ? '' : ': $subtitle';
    print('$title$sub by $author, $pages pages');
  }
}

void main() {
  var dune = Book(title: 'Dune', author: 'Frank Herbert', pages: 412);
  var hobbit = Book(
    author: 'J. R. R. Tolkien',
    title: 'The Hobbit',
    subtitle: 'There and Back Again',
  );

  dune.describe();
  hobbit.describe();
}
