import 'dart:async';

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

  factory Book.fromMap(Map<String, Object?> map) {
    if (map case {'title': String title, 'author': String author, 'year': int year, 'genre': String genre}) {
      return Book(title: title, author: author, year: year, genre: Genre.values.byName(genre));
    }
    throw FormatException('Skipped a bad record: ${map['title']}');
  }

  bool get isAvailable => borrowedBy == null;

  @override
  String toString() => '${genre.icon} $title ($year)${isAvailable ? '' : ' · out'}';
}

class Member {
  final String name;
  final int maxLoans;
  final _loans = <Book>[];

  Member(this.name, {this.maxLoans = 2});

  List<Book> get loans => List.unmodifiable(_loans);
  bool get canBorrow => _loans.length < maxLoans;

  void addLoan(Book book) => _loans.add(book);
  void removeLoan(Book book) => _loans.remove(book);
}

sealed class LoanResult {}

class Borrowed extends LoanResult {
  final Book book;
  final Member member;
  Borrowed(this.book, this.member);
}

class AlreadyOut extends LoanResult {
  final Book book;
  AlreadyOut(this.book);
}

class LimitReached extends LoanResult {
  final Member member;
  LimitReached(this.member);
}

class NotFound extends LoanResult {
  final String title;
  NotFound(this.title);
}

extension BookList on List<Book> {
  String get titles => isEmpty ? '—' : map((b) => b.title).join(', ');
}

class Library {
  final _books = <Book>[];
  final _members = <String, Member>{};
  final _events = StreamController<String>.broadcast();

  Stream<String> get events => _events.stream;

  void addBook(Book book) => _books.add(book);
  void join(Member member) => _members[member.name] = member;
  Member? member(String name) => _members[name];

  List<Book> byGenre(Genre genre) => _books.where((b) => b.genre == genre).toList();

  List<Book> search(String query) {
    final q = query.toLowerCase();
    return _books
        .where((b) => b.title.toLowerCase().contains(q) || b.author.toLowerCase().contains(q))
        .toList();
  }

  ({int total, int available, int out}) get stats {
    final available = _books.where((b) => b.isAvailable).length;
    return (total: _books.length, available: available, out: _books.length - available);
  }

  String get report => [
        for (final genre in Genre.values)
          '${genre.icon} ${genre.label.padRight(8)} ${byGenre(genre).titles}',
      ].join('\n');

  List<Book> loansOf(String name) => _members[name]?.loans ?? [];

  List<Book> byYear() => [..._books]..sort((a, b) => a.year.compareTo(b.year));

  LoanResult borrow(Member member, String title) {
    if (title.trim().isEmpty) return NotFound(title);
    final matches = search(title);
    if (matches.isEmpty) return NotFound(title);
    final book = matches.first;
    if (!book.isAvailable) return AlreadyOut(book);
    if (!member.canBorrow) return LimitReached(member);
    book.borrowedBy = member.name;
    member.addLoan(book);
    _events.add('📤 ${member.name} borrowed ${book.title}');
    return Borrowed(book, member);
  }

  bool giveBack(String title) {
    final book = search(title).where((b) => !b.isAvailable).firstOrNull;
    if (book == null) return false;
    _members[book.borrowedBy]?.removeLoan(book);
    _events.add('📥 ${book.borrowedBy} returned ${book.title}');
    book.borrowedBy = null;
    return true;
  }

  Future<int> load() async {
    final records = await fetchCatalogue();
    var skipped = 0;
    for (final record in records) {
      try {
        addBook(Book.fromMap(record));
      } on FormatException catch (e) {
        skipped++;
        print('⚠️ ${e.message}');
      }
    }
    return skipped;
  }
}

String message(LoanResult result) => switch (result) {
      Borrowed(:final book, :final member) => '✅ Enjoy ${book.title}, ${member.name}!',
      AlreadyOut(:final book) => '⏳ ${book.title} is out with ${book.borrowedBy}',
      LimitReached(:final member) => '🚫 ${member.name} can only borrow ${member.maxLoans}',
      NotFound(:final title) => '❓ No book matching "$title"',
    };

Future<List<Map<String, Object?>>> fetchCatalogue() async {
  await Future.delayed(Duration(milliseconds: 800));
  return [
    {'title': 'Dune', 'author': 'Frank Herbert', 'year': 1965, 'genre': 'fiction'},
    {'title': 'Cosmos', 'author': 'Carl Sagan', 'year': 1980, 'genre': 'science'},
    {'title': 'SPQR', 'author': 'Mary Beard', 'year': 2015, 'genre': 'history'},
    {'title': 'Lost pages', 'year': 'unknown'},
    {'title': 'Foundation', 'author': 'Isaac Asimov', 'year': 1951, 'genre': 'fiction'},
  ];
}

String run(Library library, String command) => switch (command.split(' ')) {
      ['list'] => library.search('').join('\n'),
      ['search', var query] => library.search(query).join('\n'),
      ['borrow', var name, var title] => switch (library.member(name)) {
          final member? => message(library.borrow(member, title)),
          null => '❓ No member called $name',
        },
      ['return', var title] => library.giveBack(title) ? '🙏 Thanks!' : '❓ $title is not out',
      ['stats'] => '${library.stats}',
      ['report'] => library.report,
      _ => 'Commands: list · search · borrow · return · stats',
    };

Future<void> main() async {
  final library = Library()
    ..join(Member('Mia'))
    ..join(Member('Omar', maxLoans: 1));
  library.events.listen((event) => print('   🔔 $event'));

  print('Loading catalogue...');
  final skipped = await library.load();
  print('Loaded ${library.stats.total} books, skipped $skipped');

  final script = ['list', 'borrow Mia dune', 'borrow Omar dune', 'search sagan',
      'borrow Omar cosmos', 'return dune', 'stats', 'report', 'help'];
  for (final command in script) {
    print('> $command');
    print(run(library, command));
    await Future.delayed(Duration.zero);
  }
}
