class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);
}

void main() {
  var a = const Point(1, 2);
  var b = const Point(1, 2);
  var c = Point(1, 2);
  var d = Point(1, 2);

  print(identical(a, b));
  print(identical(c, d));
}
