String route(List<String> parts) => switch (parts) {
      [] => 'Home',
      ['books'] => 'All books',
      ['books', var id] => 'Book $id',
      ['books', var id, 'reviews'] => 'Reviews of book $id',
      [var first, ...] => 'Unknown page: $first',
    };

void main() {
  for (var path in ['/', '/books', '/books/42', '/books/42/reviews', '/settings']) {
    var parts = path.split('/').where((p) => p.isNotEmpty).toList();
    print('${path.padRight(18)} → ${route(parts)}');
  }
}
