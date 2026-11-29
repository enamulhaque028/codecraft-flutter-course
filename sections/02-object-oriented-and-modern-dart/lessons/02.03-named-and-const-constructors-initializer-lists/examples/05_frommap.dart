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

  @override
  String toString() => '$title by $author ($pages pages)';
}

void main() {
  var saved = {'title': 'Dune', 'author': 'Frank Herbert', 'pages': 412};
  var fromServer = {'title': 'Cosmos', 'author': 'Carl Sagan'};

  print(Book.fromMap(saved));
  print(Book.fromMap(fromServer));
}
