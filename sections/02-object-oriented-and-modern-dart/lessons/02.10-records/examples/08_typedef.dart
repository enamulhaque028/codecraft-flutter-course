typedef Point = ({double x, double y});

double distance(Point a, Point b) {
  final dx = a.x - b.x, dy = a.y - b.y;
  return (dx * dx + dy * dy).toDouble();
}

void main() {
  Point home = (x: 0, y: 0);
  Point cafe = (x: 3, y: 4);
  print('Squared distance: ${distance(home, cafe)}');
}
