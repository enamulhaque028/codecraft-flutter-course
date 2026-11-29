class Book {
  final String title;
  final String author;
  int pages;

  Book(this.title, this.author, this.pages);

  void describe() {
    print('$title by $author, $pages pages');
  }
}

void main() {
  var dune = Book('Dune', 'Frank Herbert', 412);
  dune.pages = 896;
  dune.describe();
}
