var level = 1;

void main() {
  var level = 5;
  print('Inside main: $level');
  showLevel();
}

void showLevel() {
  print('Top-level: $level');
}
