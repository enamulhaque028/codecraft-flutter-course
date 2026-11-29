Future<void> main() async {
  print('A');
  Future.delayed(Duration.zero, () => print('B'));
  print('C');
  await Future.delayed(Duration(milliseconds: 10));
  print('D');
}
