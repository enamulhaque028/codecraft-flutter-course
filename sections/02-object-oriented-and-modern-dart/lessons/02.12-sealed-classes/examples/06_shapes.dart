import 'dart:math';

sealed class Shape {}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);
}

class Square extends Shape {
  final double side;
  Square(this.side);
}

double area(Shape shape) => switch (shape) {
      Circle(:final radius) => pi * radius * radius,
      Square(:final side) => side * side,
    };

double perimeter(Shape shape) => switch (shape) {
      Circle(:final radius) => 2 * pi * radius,
      Square(:final side) => 4 * side,
    };

void main() {
  for (final shape in [Circle(1), Square(2)]) {
    final a = area(shape).toStringAsFixed(2);
    final p = perimeter(shape).toStringAsFixed(2);
    print('${shape.runtimeType}: area $a, perimeter $p');
  }
}
