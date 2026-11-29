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

void main() {
  print('Every loan outcome has a type now.');
}
