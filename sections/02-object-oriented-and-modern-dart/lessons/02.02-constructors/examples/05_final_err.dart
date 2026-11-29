class Book {
  final String title;
  final String author;
  int pages;

  Book(this.title, this.author, this.pages);
}

void main() {
  var dune = Book('Dune', 'Frank Herbert', 412);
  dune.title = 'Dune Messiah';
}
