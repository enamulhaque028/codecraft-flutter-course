sealed class Result<T> {}

class Ok<T> extends Result<T> {
  final T value;
  Ok(this.value);
}

class Err<T> extends Result<T> {
  final String message;
  Err(this.message);
}

Result<int> parseAge(String input) {
  final age = int.tryParse(input);
  return age == null ? Err('"$input" is not a number') : Ok(age);
}

void main() {
  for (final input in ['29', 'abc']) {
    final message = switch (parseAge(input)) {
      Ok(:final value) => 'Age: $value',
      Err(:final message) => 'Error: $message',
    };
    print(message);
  }
}
