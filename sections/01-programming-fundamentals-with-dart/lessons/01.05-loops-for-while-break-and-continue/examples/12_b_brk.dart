void main() {
  for (var n = 51; n <= 100; n++) {
    if (n % 7 == 0) {
      print('First multiple of 7 after 50: $n');
      break;
    }
  }
}
