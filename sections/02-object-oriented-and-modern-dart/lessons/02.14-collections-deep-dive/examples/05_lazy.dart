void main() {
  var shelves = [['Dune', 'Cosmos'], ['SPQR'], ['The Hobbit', 'Foundation']];
  var allBooks = shelves.expand((shelf) => shelf).toList();
  print(allBooks);

  var longTitles = allBooks.where((book) {
    print('  checking $book');
    return book.length > 5;
  });
  print('Nothing checked yet...');
  print(longTitles.first);
}
