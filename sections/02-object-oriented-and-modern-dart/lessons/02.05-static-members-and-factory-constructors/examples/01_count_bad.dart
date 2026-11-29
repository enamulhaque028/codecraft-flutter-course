class Book {
  final String title;
  int count = 0;

  Book(this.title) {
    count++;
  }
}

void main() {
  var a = Book('Dune');
  var b = Book('Cosmos');
  print(a.count);
  print(b.count);
}
