class Shape {
  double area() => 0;
}

void main() {
  var mystery = Shape();
  print('A shape with an area of ${mystery.area()}?');
}
