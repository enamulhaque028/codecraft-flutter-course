class Plain {}

void main() {
  var p = Plain();
  print(p is Object);
  print(p.toString());
  print(p.runtimeType);
}
