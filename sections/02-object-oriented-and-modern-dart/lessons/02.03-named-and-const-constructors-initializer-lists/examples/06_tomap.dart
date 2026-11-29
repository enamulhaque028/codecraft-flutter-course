class Book {
  final String title;
  final String author;
  final int pages;

  Book(this.title, this.author, this.pages);

  Book.fromMap(Map<String, Object?> map)
      : title = map['title'] as String,
        author = map['author'] as String,
        pages = map['pages'] as int? ?? 0;

  Map<String, Object?> toMap() => {'title': title, 'author': author, 'pages': pages};
}

void main() {
  var cosmos = Book('Cosmos', 'Carl Sagan', 365);
  var map = cosmos.toMap();
  print(map);

  var copy = Book.fromMap(map);
  print('${copy.title}, ${copy.pages} pages');
}
