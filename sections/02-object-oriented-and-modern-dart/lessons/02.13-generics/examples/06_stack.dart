class Stack<T> {
  final _items = <T>[];

  void push(T item) => _items.add(item);
  T pop() => _items.removeLast();
  T? get peek => _items.isEmpty ? null : _items.last;
  int get length => _items.length;
}

void main() {
  var history = Stack<String>();
  history.push('Home');
  history.push('Books');
  history.push('Dune');
  print('Now on: ${history.peek}');

  history.pop();
  print('Back to: ${history.peek}');
  print('Screens in history: ${history.length}');
}
