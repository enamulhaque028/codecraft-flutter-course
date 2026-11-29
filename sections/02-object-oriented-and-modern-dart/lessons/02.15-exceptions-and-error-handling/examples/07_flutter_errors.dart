Future<void> loadBooks() async {
  try {
    final books = await api.fetchBooks();
    state = Loaded(books);
  } on SocketException {
    state = Failed('No internet connection');
  } catch (e) {
    state = Failed('Something went wrong');
  }
}
