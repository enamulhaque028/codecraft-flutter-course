void main() {
  var value = 100.0;
  var halvings = 0;

  while (value > 1) {
    value /= 2;
    halvings++;
  }
  print('$halvings halvings, ending at $value');
}
