abstract class Shape {
  final String name;
  Shape(this.name);

  double area();

  String get summary => '$name: ${area().toStringAsFixed(1)} m²';
}

class Room extends Shape {
  final double width, length;
  Room(String name, this.width, this.length) : super(name);

  @override
  double area() => width * length;
}

void main() {
  for (final room in [Room('Kitchen', 3, 4), Room('Bedroom', 3.5, 4.2)]) {
    print(room.summary);
  }
}
