Future<void> save() async {
  await Future.delayed(Duration(milliseconds: 200));
  throw Exception('Disk full');
}

Future<void> main() async {
  try {
    await save();
    print('Saved!');
  } catch (e) {
    print('Caught: $e');
  }
}
