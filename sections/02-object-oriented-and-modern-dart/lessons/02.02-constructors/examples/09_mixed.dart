class Book {
  final String title;
  final String author;
  final int pages;

  Book(this.title, {required this.author, this.pages = 0});
}

void main() {
  var dune = Book('Dune', author: 'Frank Herbert', pages: 412);
  var hobbit = Book('The Hobbit', author: 'J. R. R. Tolkien');

  print('${dune.title}: ${dune.pages} pages');
  print('${hobbit.title}: ${hobbit.pages} pages');
}
