class Point {
  int x;
  final int y;

  const Point(this.x, this.y);
}

void main() {
  print(const Point(1, 2).y);
}
