class Song {
  final String title;
  final String artist;
  final int? year;

  Song(this.title, this.artist, [this.year]);

  @override
  String toString() => year == null ? '$title · $artist' : '$title · $artist ($year)';
}

void main() {
  print(Song('Imagine', 'John Lennon', 1971));
  print(Song('Untitled demo', 'Mia'));
}
