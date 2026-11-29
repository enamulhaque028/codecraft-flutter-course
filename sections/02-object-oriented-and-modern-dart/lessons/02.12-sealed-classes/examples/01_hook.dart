class LoadResult {
  final List<String>? books;
  final String? error;
  final bool isLoading;

  LoadResult({this.books, this.error, this.isLoading = false});
}

void main() {
  var weird = LoadResult(books: ['Dune'], error: 'Timeout', isLoading: true);
  print('Loading: ${weird.isLoading}');
  print('Books: ${weird.books}');
  print('Error: ${weird.error}');
}
