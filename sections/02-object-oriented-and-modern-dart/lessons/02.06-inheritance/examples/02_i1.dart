class MediaItem {
  final String title;
  final int year;

  MediaItem(this.title, this.year);

  int get age => 2026 - year;

  void describe() {
    print('$title ($year), $age years old');
  }
}

class Book extends MediaItem {
  final String author;

  Book(super.title, super.year, this.author);
}

void main() {
  var dune = Book('Dune', 1965, 'Frank Herbert');
  dune.describe();
  print(dune.author);
}
