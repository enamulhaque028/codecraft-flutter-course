class Book {
  final String title;
  final String author;

  Book(this.title, this.author) {
    print('📚 New book on the shelf: $title');
  }
}

void main() {
  print('Opening the library...');
  var dune = Book('Dune', 'Frank Herbert');
  var cosmos = Book('Cosmos', 'Carl Sagan');
  print('We have ${dune.title} and ${cosmos.title}');
}
