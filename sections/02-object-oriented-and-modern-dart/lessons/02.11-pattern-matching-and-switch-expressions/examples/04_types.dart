String describe(Object? value) => switch (value) {
      null => 'nothing at all',
      int n when n < 0 => 'a negative number',
      int n => 'the number $n',
      String s when s.isEmpty => 'an empty string',
      String s => 'the text "$s"',
      _ => 'something else',
    };

void main() {
  for (var value in [42, -7, 'hi', '', null, 3.14]) {
    print(describe(value));
  }
}
