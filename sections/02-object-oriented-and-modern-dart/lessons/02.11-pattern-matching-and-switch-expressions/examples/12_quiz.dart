String check(List<int> list) => switch (list) {
      [] => 'empty',
      [_] => 'one',
      [var a, var b] when a == b => 'pair',
      _ => 'many',
    };

void main() {
  print(check([4, 4]));
}
