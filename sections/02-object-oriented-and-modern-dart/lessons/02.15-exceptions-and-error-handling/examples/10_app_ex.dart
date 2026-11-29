sealed class AppException implements Exception {
  final String message;
  AppException(this.message);
}

class NetworkException extends AppException {
  NetworkException() : super('No internet connection');
}

class ValidationException extends AppException {
  final String field;
  ValidationException(this.field) : super('Please check the $field');
}

void save(String email) {
  if (!email.contains('@')) throw ValidationException('email');
  throw NetworkException();
}

void main() {
  for (final email in ['mia.example.com', 'mia@example.com']) {
    try {
      save(email);
    } on AppException catch (e) {
      final icon = switch (e) {
        NetworkException() => '📡',
        ValidationException() => '✏️',
      };
      print('$icon ${e.message}');
    }
  }
}
