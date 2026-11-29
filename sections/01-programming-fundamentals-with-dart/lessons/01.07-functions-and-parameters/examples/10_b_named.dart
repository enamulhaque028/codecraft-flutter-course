void createAccount({required String name, required int age, bool isAdmin = false, bool newsletter = true}) {
  print('$name, $age, admin: $isAdmin, newsletter: $newsletter');
}

void main() {
  createAccount(name: 'Mia', age: 25);
  createAccount(age: 31, name: 'Omar', isAdmin: true);
}
