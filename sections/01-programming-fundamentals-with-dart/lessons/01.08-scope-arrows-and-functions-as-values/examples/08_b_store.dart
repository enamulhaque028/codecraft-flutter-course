int square(int x) => x * x;

void main() {
  var operation = square;
  print(operation(6));

  var shout = (String s) => s.toUpperCase();
  print(shout('hi'));
}
