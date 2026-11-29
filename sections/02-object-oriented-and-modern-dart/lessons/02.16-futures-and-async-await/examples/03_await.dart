Future<String> fetchUser() =>
    Future.delayed(Duration(seconds: 1), () => 'Mia');

Future<void> main() async {
  print('1. Asking the server for the user...');
  var user = await fetchUser();
  print('2. Got: $user');
  print('3. Done');
}
