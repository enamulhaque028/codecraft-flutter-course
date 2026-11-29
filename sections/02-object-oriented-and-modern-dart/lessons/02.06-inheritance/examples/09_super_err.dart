class MediaItem {
  final String title;

  MediaItem(this.title);
}

class Podcast extends MediaItem {
  final String host;

  Podcast(this.host);
}

void main() {
  print(Podcast('Mia').host);
}
