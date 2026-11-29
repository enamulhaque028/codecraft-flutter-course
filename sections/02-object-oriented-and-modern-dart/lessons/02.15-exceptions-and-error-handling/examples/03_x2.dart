void pick(List<String> items, String input) {
  try {
    final index = int.parse(input);
    print('You picked ${items[index]}');
  } on FormatException {
    print('"$input" is not a number');
  } on RangeError {
    print('There is no item number $input');
  } finally {
    print('  (done with "$input")');
  }
}

void main() {
  final drinks = ['Tea', 'Coffee', 'Juice'];
  pick(drinks, '1');
  pick(drinks, 'two');
  pick(drinks, '7');
}
