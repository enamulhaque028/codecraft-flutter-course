class InvalidAgeException implements Exception {
  final String message;
  InvalidAgeException(this.message);

  @override
  String toString() => message;
}

int parseAge(String input) {
  final age = int.tryParse(input.trim());
  if (age == null) throw InvalidAgeException('"$input" is not a number');
  if (age < 0 || age > 130) throw InvalidAgeException('$age is not a realistic age');
  return age;
}

void main() {
  for (final input in ['29', ' 41 ', 'abc', '200']) {
    try {
      print('✅ Age: ${parseAge(input)}');
    } on InvalidAgeException catch (e) {
      print('❌ $e');
    }
  }
}
