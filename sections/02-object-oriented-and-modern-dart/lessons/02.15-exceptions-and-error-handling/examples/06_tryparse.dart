void main() {
  for (final input in ['42', 'forty-two']) {
    final number = int.tryParse(input);
    print(number == null ? '"$input" is not a number' : 'Got $number');
  }
}
