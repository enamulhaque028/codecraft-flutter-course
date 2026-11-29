void main() {
  var savings = 1000.0;
  var years = 0;

  while (savings < 2000) {
    savings *= 1.1;
    years++;
  }
  print('Doubled after $years years');
}
