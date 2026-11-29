class Volume {
  int _level = 5;

  int get level => _level;
  bool get isMuted => _level == 0;

  set level(int value) => _level = value.clamp(0, 10);

  void up() => level = _level + 1;
  void down() => level = _level - 1;
}

void main() {
  var tv = Volume();
  tv.up();
  tv.up();
  print('Level: ${tv.level}');

  tv.level = 42;
  print('Level: ${tv.level}');

  tv.level = -3;
  print('Level: ${tv.level}, muted: ${tv.isMuted}');
}
