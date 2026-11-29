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

  @override
  void describe() {
    super.describe();
    print('  ✍️ by $author');
  }
}

class Movie extends MediaItem {
  final int minutes;

  Movie(super.title, super.year, this.minutes);

  @override
  void describe() {
    super.describe();
    print('  🎬 $minutes minutes');
  }
}

void main() {
  var dune = Book('Dune', 1965, 'Frank Herbert');
  var matrix = Movie('The Matrix', 1999, 136);
  dune.describe();
  matrix.describe();
}
