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

void main() {
  var state = LoadState();
  print(state);
}
