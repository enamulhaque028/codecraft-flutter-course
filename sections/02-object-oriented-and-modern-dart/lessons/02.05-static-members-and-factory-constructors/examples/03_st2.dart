class Book {
  static const maxTitleLength = 40;
  static int count = 0;
  final String title;

  Book(this.title) {
    count++;
  }

  static bool isValidTitle(String title) =>
      title.isNotEmpty && title.length <= maxTitleLength;
}

void main() {
  print(Book.isValidTitle('Dune'));
  print(Book.isValidTitle(''));
  print(Book.maxTitleLength);
}
