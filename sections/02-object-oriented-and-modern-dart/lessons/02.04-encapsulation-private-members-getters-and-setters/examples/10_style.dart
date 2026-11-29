// ❌ A habit from other languages: getter + setter that add nothing
class Person {
  String _name = '';

  String get name => _name;
  set name(String value) => _name = value;
}

// ✅ The Dart way: a plain field does the same job.
// Add a getter or setter later, only when you need the logic.
class Person2 {
  String name = '';
}
