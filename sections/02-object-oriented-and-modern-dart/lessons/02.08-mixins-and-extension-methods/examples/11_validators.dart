mixin Validators {
  String? validateEmail(String value) =>
      value.contains('@') ? null : 'Please enter a valid email';

  String? validatePassword(String value) =>
      value.length >= 8 ? null : 'Use at least 8 characters';
}

class SignUpForm with Validators {
  void submit(String email, String password) {
    final errors = [validateEmail(email), validatePassword(password)].whereType<String>();
    print(errors.isEmpty ? '✅ Account created' : '❌ ${errors.join(' · ')}');
  }
}

void main() {
  final form = SignUpForm();
  form.submit('mia.example.com', '1234');
  form.submit('mia@example.com', 'correct-horse');
}
