class Book {
  final String title;
  final String author;
  late final String shelfCode;

  Book(this.title, this.author) {
    var initials = author.split(' ').map((word) => word[0]).join();
    shelfCode = '$initials-${title.length}';
  }
}

void main() {
  var dune = Book('Dune', 'Frank Herbert');
  print(dune.shelfCode);
}
