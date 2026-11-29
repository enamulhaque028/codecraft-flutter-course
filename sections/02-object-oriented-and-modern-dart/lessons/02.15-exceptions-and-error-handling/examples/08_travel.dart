void level3() => throw FormatException('Deep problem in level three');

void level2() {
  print('level 2: calling level 3');
  level3();
  print('level 2: this line never runs');
}

void level1() {
  try {
    level2();
  } on FormatException catch (e) {
    print('level 1 caught it: ${e.message}');
  }
}

void main() {
  level1();
  print('main carries on');
}
