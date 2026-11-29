class Point {
  final int x, y;
  const Point(this.x, this.y);
}

void main() {
  print(identical(const Point(0, 0), const Point(0, 0)));
}
