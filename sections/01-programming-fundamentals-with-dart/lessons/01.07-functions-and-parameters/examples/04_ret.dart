double area(double width, double height) {
  return width * height;
}

void main() {
  var kitchen = area(3.5, 4);
  var bedroom = area(3, 3);
  print('Kitchen: $kitchen m²');
  print('Total: ${kitchen + bedroom} m²');
}
