void main() {
  try {
    print('A');
    throw Exception('oops');
  } catch (e) {
    print('B');
  } finally {
    print('C');
  }
  print('D');
}
