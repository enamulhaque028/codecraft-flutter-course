int loadScore(String raw) {
  try {
    return int.parse(raw);
  } catch (e) {
    print('📝 Log: bad score "$raw"');
    rethrow;
  }
}

void main() {
  try {
    loadScore('9x');
  } on FormatException catch (e) {
    print('Caught in main: ${e.message}');
  }
}
