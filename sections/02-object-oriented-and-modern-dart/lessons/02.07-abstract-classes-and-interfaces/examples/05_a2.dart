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

  @override
  double area() => base * height / 2;
}

void main() {
  var shapes = <Shape>[Circle(2), Rectangle(3, 4), Triangle(3, 4)];
  for (var shape in shapes) {
    shape.describe();
  }
  var total = shapes.fold<double>(0, (sum, s) => sum + s.area());
  print('Total area: ${total.toStringAsFixed(1)}');
}
