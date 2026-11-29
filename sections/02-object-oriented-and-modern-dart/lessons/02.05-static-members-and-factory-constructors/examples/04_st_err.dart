class Book {
  static int count = 0;
  final String title;

  Book(this.title);

  static void shout() {
    print(title.toUpperCase());
  }
}

void main() {
  Book.shout();
}
