import 'dart:math';

abstract class Shape {
  double area();

  void describe() {
    print('$runtimeType with area ${area().toStringAsFixed(1)}');
  }
}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);

  @override
  double area() => pi * radius * radius;
}

class Rectangle extends Shape {
  final double width, height;
  Rectangle(this.width, this.height);

  @override
  double area() => width * height;
}

class Hexagon extends Shape {
  final double side;
  Hexagon(this.side);

  @override
  double aera() => 2.598 * side * side;
}

void main() {
  Hexagon(2).describe();
}
