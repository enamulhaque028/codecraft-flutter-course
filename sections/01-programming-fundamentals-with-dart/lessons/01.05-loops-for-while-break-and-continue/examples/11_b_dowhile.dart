void main() {
  var tries = 10;

  while (tries < 3) {
    print('while: try $tries');
    tries++;
  }

  do {
    print('do-while: try $tries');
    tries++;
  } while (tries < 3);
}
