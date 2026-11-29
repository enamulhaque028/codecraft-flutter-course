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

class Triangle extends Shape {
  final double base, height;
  Triangle(this.base, this.height);
}

void main() {
  Triangle(3, 4).describe();
}
