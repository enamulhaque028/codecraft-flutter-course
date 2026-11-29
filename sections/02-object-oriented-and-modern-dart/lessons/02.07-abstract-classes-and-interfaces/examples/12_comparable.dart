class Book implements Comparable<Book> {
  final String title;
  final int pages;
  Book(this.title, this.pages);

  @override
  int compareTo(Book other) => pages.compareTo(other.pages);

  @override
  String toString() => '$title ($pages)';
}

void main() {
  var books = [Book('SPQR', 608), Book('Dune', 412), Book('Cosmos', 365)];
  books.sort();
  print(books);
  print(books.first.compareTo(books.last));
}
