class Book {
  final String title;
  final int year;
  final String author;

  Book(this.title, this.year, this.author);

  int get age => 2026 - year;
  void describe() => print('$title ($year), $age years old');
}

class Movie {
  final String title;
  final int year;
  final int minutes;

  Movie(this.title, this.year, this.minutes);

  int get age => 2026 - year;
  void describe() => print('$title ($year), $age years old');
}
