Future<String> fetchUser() =>
    Future.delayed(Duration(seconds: 1), () => 'Mia');

void main() {
  print('1. Asking the server for the user...');
  var user = fetchUser();
  print('2. Got: $user');
  print('3. Done');
}
