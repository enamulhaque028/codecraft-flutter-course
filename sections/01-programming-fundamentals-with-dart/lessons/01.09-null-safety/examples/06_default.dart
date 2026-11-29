void main() {
  String? savedTheme;
  var theme = savedTheme ?? 'light';
  print('Theme: $theme');

  int? lastScore;
  print('Last score: ${lastScore ?? 0}');
}
