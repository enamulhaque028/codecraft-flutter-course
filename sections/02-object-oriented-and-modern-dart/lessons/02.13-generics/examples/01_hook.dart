class Box {
  final dynamic value;
  Box(this.value);
}

void main() {
  var box = Box('Dune');
  var pages = box.value + 10;
  print(pages);
}
