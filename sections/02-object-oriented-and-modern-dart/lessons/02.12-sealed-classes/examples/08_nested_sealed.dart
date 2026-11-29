sealed class LoadState {}

class Loading extends LoadState {}

class Loaded extends LoadState {
  final List<String> books;
  Loaded(this.books);
}

sealed class Failed extends LoadState {}

class NoInternet extends Failed {}

class ServerError extends Failed {
  final int code;
  ServerError(this.code);
}

String render(LoadState state) => switch (state) {
      Loading() => '⏳ Loading...',
      Loaded(:final books) when books.isEmpty => '🫙 No books yet',
      Loaded(:final books) => '📚 ${books.join(', ')}',
      NoInternet() => '📡 Check your connection',
      ServerError(code: >= 500) => '🛠️ Our server is down. Try again soon.',
      ServerError(:final code) => '❌ Error $code',
    };

void main() {
  for (final state in [Loaded([]), Loaded(['Dune']), NoInternet(), ServerError(503), ServerError(404)]) {
    print(render(state));
  }
}
