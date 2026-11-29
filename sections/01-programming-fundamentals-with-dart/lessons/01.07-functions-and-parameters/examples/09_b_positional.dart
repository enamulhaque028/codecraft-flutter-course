void createAccount(String name, int age, bool isAdmin, bool newsletter) {
  print('$name, $age, admin: $isAdmin, newsletter: $newsletter');
}

void main() {
  createAccount('Mia', 25, true, false);
}
