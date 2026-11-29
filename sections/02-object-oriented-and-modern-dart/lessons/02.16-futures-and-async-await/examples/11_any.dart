Future<String> mirror(String name, int ms) =>
    Future.delayed(Duration(milliseconds: ms), () => name);

Future<void> main() async {
  final fastest = await Future.any([
    mirror('🇸🇬 Singapore server', 300),
    mirror('🇩🇪 Frankfurt server', 120),
    mirror('🇺🇸 Virginia server', 450),
  ]);
  print('First answer from: $fastest');
}
