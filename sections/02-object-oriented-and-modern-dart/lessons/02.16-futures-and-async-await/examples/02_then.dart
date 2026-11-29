Future<String> fetchUser() =>
    Future.delayed(Duration(seconds: 1), () => 'Mia');

void main() {
  print('Ordering...');
  fetchUser().then((user) => print('🔔 Buzzer! Hello, $user'));
  print('Meanwhile, I read my book 📖');
}
