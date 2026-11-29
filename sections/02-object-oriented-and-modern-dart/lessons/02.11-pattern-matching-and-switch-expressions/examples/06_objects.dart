class Point {
  final int x, y;
  const Point(this.x, this.y);
}

String locate(Point p) => switch (p) {
      Point(x: 0, y: 0) => 'the origin',
      Point(x: 0) => 'on the y axis',
      Point(y: 0) => 'on the x axis',
      Point(:var x, :var y) when x == y => 'on the diagonal',
      _ => 'somewhere else',
    };

void main() {
  for (var p in [Point(0, 0), Point(0, 5), Point(3, 3), Point(2, 7)]) {
    print('(${p.x}, ${p.y}) is ${locate(p)}');
  }
}
