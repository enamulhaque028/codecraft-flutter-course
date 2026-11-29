Future<String> fetchProfile({required bool online}) async {
  await Future.delayed(Duration(milliseconds: 500));
  if (!online) throw Exception('No internet connection');
  return 'Mia · 29 · Dhaka';
}

Future<void> main() async {
  for (final online in [true, false]) {
    try {
      print('✅ ${await fetchProfile(online: online)}');
    } catch (e) {
      print('❌ $e');
    }
  }
}
