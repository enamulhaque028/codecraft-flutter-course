abstract class Printable {
  String toLabel();
}

abstract class Shareable {
  String shareLink();
}

class Book implements Printable, Shareable {
  final String title;
  Book(this.title);

  @override
  String toLabel() => '📖 $title';

  @override
  String shareLink() => 'https://library.example/${title.toLowerCase()}';
}

class Playlist implements Shareable {
  final String name;
  Playlist(this.name);

  @override
  String shareLink() => 'https://music.example/$name';
}

void share(Shareable item) => print('Sharing ${item.shareLink()}');

void main() {
  var dune = Book('Dune');
  print(dune.toLabel());
  share(dune);
  share(Playlist('focus'));
}
