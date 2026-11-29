Future<void> save() async {
  await Future.delayed(Duration(milliseconds: 200));
  throw Exception('Disk full');
}

Future<void> main() async {
  try {
    save();
    print('Saved! (or so we think)');
  } catch (e) {
    print('Caught: $e');
  }
}
