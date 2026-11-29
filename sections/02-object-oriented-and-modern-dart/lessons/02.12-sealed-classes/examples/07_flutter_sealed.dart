@override
Widget build(BuildContext context) {
  return switch (state) {
    Loading() => const CircularProgressIndicator(),
    Loaded(:final books) => BookList(books: books),
    Failed(:final message) => ErrorView(message: message),
  };
}
