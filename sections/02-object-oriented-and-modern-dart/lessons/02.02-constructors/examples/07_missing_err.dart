class Book {
  final String title;
  final String author;

  Book({required this.title, required this.author});
}

void main() {
  var book = Book(title: 'Dune');
  print(book.title);
}
