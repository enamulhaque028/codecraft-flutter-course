class Movie {
  String title = '';
  int year = 0;
  double rating = 0;

  bool isClassic() => year < 2000;

  @override
  String toString() => '$title ($year) ⭐ $rating';
}

void main() {
  var matrix = Movie()
    ..title = 'The Matrix'
    ..year = 1999
    ..rating = 8.7;
  var inception = Movie()
    ..title = 'Inception'
    ..year = 2010
    ..rating = 8.8;

  for (var movie in [matrix, inception]) {
    print('$movie · classic: ${movie.isClassic()}');
  }
}
