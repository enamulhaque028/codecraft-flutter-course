import 'dart:async';

Future<String> slowServer() async {
  await Future.delayed(Duration(seconds: 3));
  return 'fresh data';
}

Future<void> main() async {
  try {
    final data = await slowServer().timeout(Duration(seconds: 1));
    print(data);
  } on TimeoutException {
    print('⏱️ The server is too slow. Showing saved data instead.');
  }
}
