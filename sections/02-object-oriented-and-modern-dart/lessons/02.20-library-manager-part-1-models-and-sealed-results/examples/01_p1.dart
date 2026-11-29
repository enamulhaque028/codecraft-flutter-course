enum Genre {
  fiction('📕', 'Fiction'),
  science('🔭', 'Science'),
  history('🏛️', 'History');

  const Genre(this.icon, this.label);

  final String icon;
  final String label;
}

class Book {
  final String title;
  final String author;
  final int year;
  final Genre genre;
  String? borrowedBy;

  Book({required this.title, required this.author, required this.year, required this.genre});

  bool get isAvailable => borrowedBy == null;

  @override
  String toString() => '${genre.icon} $title ($year)${isAvailable ? '' : ' · out'}';
}

void main() {
  final dune = Book(title: 'Dune', author: 'Frank Herbert', year: 1965, genre: Genre.fiction);
  print(dune);
  dune.borrowedBy = 'Mia';
  print(dune);
  print('${dune.genre.label} · available: ${dune.isAvailable}');
}
