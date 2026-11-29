class Book {
  final String title;
  final String author;
  final int pages;

  Book(this.title, this.author, this.pages);

  factory Book.fromCsv(String line) {
    final parts = line.split(',').map((part) => part.trim()).toList();
    final pages = int.tryParse(parts[2]) ?? 0;
    return Book(parts[0], parts[1], pages);
  }

  @override
  String toString() => '$title by $author, $pages pages';
}

void main() {
  print(Book.fromCsv('Dune, Frank Herbert, 412'));
  print(Book.fromCsv(' Cosmos ,Carl Sagan, unknown'));
}
