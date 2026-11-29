void main() {
  Map<String, Object?> json = {'name': 'Mia', 'age': 29};

  if (json case {'name': String name, 'age': int age}) {
    print('$name is $age');
  }
}
