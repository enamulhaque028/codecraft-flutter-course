void main() {
  for (var row = 1; row <= 4; row++) {
    var line = '';
    for (var col = 1; col <= row; col++) {
      line += '* ';
    }
    print(line);
  }
}
