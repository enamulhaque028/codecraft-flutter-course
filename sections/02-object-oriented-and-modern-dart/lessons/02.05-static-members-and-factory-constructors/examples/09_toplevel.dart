// ❌ A Java habit: a class that only holds static helpers
class StringUtils {
  static String shout(String text) => text.toUpperCase();
}

// ✅ The Dart way: just write a top-level function
String shout(String text) => text.toUpperCase();
