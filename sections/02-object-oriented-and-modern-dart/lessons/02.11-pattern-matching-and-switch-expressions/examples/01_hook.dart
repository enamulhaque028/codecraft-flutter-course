void main() {
  Map<String, Object?> json = {'name': 'Mia', 'age': 29};

  if (json.containsKey('name') && json['name'] is String &&
      json.containsKey('age') && json['age'] is int) {
    var name = json['name'] as String;
    var age = json['age'] as int;
    print('$name is $age');
  }
}
