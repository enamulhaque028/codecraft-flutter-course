class Box<T> {
  final T value;
  Box(this.value);

  Box<R> map<R>(R Function(T value) transform) => Box(transform(value));

  @override
  String toString() => 'Box<$T>($value)';
}

void main() {
  var title = Box('dune');
  var length = title.map((t) => t.length);
  var shout = title.map((t) => t.toUpperCase());
  print(title);
  print(length);
  print(shout);
}
