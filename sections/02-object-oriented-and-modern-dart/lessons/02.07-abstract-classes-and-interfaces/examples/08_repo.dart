abstract interface class BookRepository {
  List<String> allTitles();
}

class MemoryRepository implements BookRepository {
  @override
  List<String> allTitles() => ['Dune', 'Cosmos'];
}

class TestRepository implements BookRepository {
  @override
  List<String> allTitles() => ['Test book A', 'Test book B', 'Test book C'];
}

void printCatalogue(BookRepository repo) {
  final titles = repo.allTitles();
  print('${titles.length} books: ${titles.join(', ')}');
}

void main() {
  printCatalogue(MemoryRepository());
  printCatalogue(TestRepository());
}
