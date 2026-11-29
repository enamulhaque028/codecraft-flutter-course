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

class AudioBook extends Book {
  final String narrator;

  AudioBook(super.title, super.year, super.author, this.narrator);

  @override
  void describe() {
    super.describe();
    print('  🎧 read by $narrator');
  }
}

void main() {
  var audio = AudioBook('Dune', 1965, 'Frank Herbert', 'Simon Vance');
  audio.describe();
  print(audio is Book);
  print(audio is MediaItem);
}
