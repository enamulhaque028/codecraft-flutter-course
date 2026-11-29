class Book {
  static int count = 0;
  final String title;

  Book(this.title) {
    count++;
  }
}

void main() {
  print('Books so far: ${Book.count}');
  Book('Dune');
  Book('Cosmos');
  Book('The Hobbit');
  print('Books so far: ${Book.count}');
}
