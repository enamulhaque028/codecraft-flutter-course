class Pair<A, B> {
  final A first;
  final B second;

  const Pair(this.first, this.second);

  Pair<B, A> swap() => Pair(second, first);

  @override
  String toString() => '($first, $second)';
}

void main() {
  var book = Pair('Dune', 412);
  print(book);
  print(book.swap());
  print(book.second + 1);
}
