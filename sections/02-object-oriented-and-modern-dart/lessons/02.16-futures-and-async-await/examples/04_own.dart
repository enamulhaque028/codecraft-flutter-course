Future<String> fetchUser() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Mia';
}

Future<List<String>> fetchOrders(String user) async {
  await Future.delayed(Duration(milliseconds: 800));
  return ['Coffee', 'Bagel'];
}

Future<void> main() async {
  final user = await fetchUser();
  final orders = await fetchOrders(user);
  print('$user ordered ${orders.join(' and ')}');
}
