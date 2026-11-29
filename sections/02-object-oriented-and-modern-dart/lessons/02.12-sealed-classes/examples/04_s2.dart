sealed class LoadState {}

class Loading extends LoadState {}

class Loaded extends LoadState {
  final List<String> books;
  Loaded(this.books);
}

class Failed extends LoadState {
  final String message;
  Failed(this.message);
}

class Empty extends LoadState {}

String render(LoadState state) => switch (state) {
      Loading() => '⏳ Loading...',
      Empty() => '🫙 No books yet',
      Loaded(:final books) => '📚 ${books.length} books: ${books.join(', ')}',
      Failed(:final message) => '❌ $message',
    };

void main() {
  for (final state in [Loading(), Empty(), Loaded(['Dune']), Failed('Server error')]) {
    print(render(state));
  }
}
