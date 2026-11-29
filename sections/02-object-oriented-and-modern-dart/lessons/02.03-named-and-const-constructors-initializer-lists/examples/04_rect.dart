class Rectangle {
  final double width;
  final double height;
  final double area;

  Rectangle(this.width, this.height) : area = width * height;

  Rectangle.square(double side) : this(side, side);
}

void main() {
  var door = Rectangle(0.9, 2.1);
  var tile = Rectangle.square(0.3);
  print('Door: ${door.area.toStringAsFixed(2)} m²');
  print('Tile: ${tile.area.toStringAsFixed(2)} m²');
}
