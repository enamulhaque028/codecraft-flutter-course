void main() {
  Map<String, Object?> response = {
    'user': {'name': 'Mia', 'tags': ['admin', 'editor']},
    'status': 200,
  };

  if (response case {'status': 200, 'user': {'name': String name, 'tags': [String firstTag, ...]}}) {
    print('$name, main role: $firstTag');
  } else {
    print('Unexpected response');
  }
}
