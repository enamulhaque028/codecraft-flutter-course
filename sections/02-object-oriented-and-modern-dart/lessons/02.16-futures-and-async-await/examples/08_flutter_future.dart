FutureBuilder<List<Book>>(
  future: loadBooks(),
  builder: (context, snapshot) {
    if (snapshot.hasError) return Text('❌ ${snapshot.error}');
    if (!snapshot.hasData) return const CircularProgressIndicator();
    return BookList(books: snapshot.data!);
  },
)
