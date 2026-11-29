Future<void> work() async {
  print('B: inside work, before await');
  await null;
  print('D: after await');
}

void main() {
  print('A: start');
  work();
  print('C: back in main');
}
