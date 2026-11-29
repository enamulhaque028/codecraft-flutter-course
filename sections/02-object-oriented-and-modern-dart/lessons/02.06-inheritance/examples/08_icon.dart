class MediaItem {
  final String title;
  MediaItem(this.title);

  String get icon => '📦';

  void show() => print('$icon $title');
}

class Book extends MediaItem {
  Book(super.title);

  @override
  String get icon => '📖';
}

class Movie extends MediaItem {
  Movie(super.title);

  @override
  String get icon => '🎬';
}

void main() {
  for (final item in [Book('Dune'), Movie('The Matrix'), MediaItem('Mystery box')]) {
    item.show();
  }
}
