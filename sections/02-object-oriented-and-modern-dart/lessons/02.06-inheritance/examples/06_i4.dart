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
  List<MediaItem> shelf = [
    Book('Dune', 1965, 'Frank Herbert'),
    Movie('The Matrix', 1999, 136),
    Book('Cosmos', 1980, 'Carl Sagan'),
  ];

  for (var item in shelf) {
    if (item is Movie) {
      print('${item.title} runs ${item.minutes} minutes');
    }
  }

  var books = shelf.whereType<Book>().length;
  print('Books on the shelf: $books');
}
