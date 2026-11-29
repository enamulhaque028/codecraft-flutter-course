Future<String> fetchTitle(int id) async {
  await Future.delayed(Duration(milliseconds: 150));
  return const {1: 'Dune', 2: 'Cosmos', 3: 'SPQR'}[id] ?? 'Unknown';
}

Future<void> main() async {
  final ids = Stream.fromIterable([1, 2, 3]);
  await for (final title in ids.asyncMap(fetchTitle)) {
    print('📖 $title');
  }
}
