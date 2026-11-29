Future<void> main() async {
  final words = Stream.fromIterable(['dart', 'dart', 'flutter', 'flutter', 'dart']);

  final unique = await words.distinct().toList();
  print(unique);

  final first = await Stream.fromIterable([3, 8, 12, 5]).firstWhere((n) => n > 7);
  print(first);
}
