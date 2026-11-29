class Book {
  String title;
  String author;
  int pages;

  Book(this.title, this.author, this.pages);

  void describe() {
    print('$title by $author, $pages pages');
  }
}

void main() {
  var dune = Book('Dune', 'Frank Herbert', 412);
  dune.describe();
}
