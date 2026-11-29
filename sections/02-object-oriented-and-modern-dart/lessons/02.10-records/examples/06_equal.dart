void main() {
  var a = (1, 'Dune');
  var b = (1, 'Dune');
  print(a == b);

  var flipped = ('Dune', 1);
  print(a == flipped);

  var x = 1, y = 2;
  (x, y) = (y, x);
  print('x = $x, y = $y');
}
