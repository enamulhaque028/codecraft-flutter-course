Future<void> task(String name, int ms) async {
  print('$name: start');
  await Future.delayed(Duration(milliseconds: ms));
  print('$name: done');
}

void main() {
  task('Download', 300);
  task('Animation', 100);
  print('main: both started');
}
