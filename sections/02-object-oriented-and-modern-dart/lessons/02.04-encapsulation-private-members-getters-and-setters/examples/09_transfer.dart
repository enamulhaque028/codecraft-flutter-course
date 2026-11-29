class BankAccount {
  final String owner;
  double _balance;

  BankAccount(this.owner, this._balance);

  double get balance => _balance;

  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) return false;
    _balance -= amount;
    return true;
  }

  void deposit(double amount) {
    if (amount > 0) _balance += amount;
  }

  bool transferTo(BankAccount other, double amount) {
    if (!withdraw(amount)) return false;
    other.deposit(amount);
    return true;
  }
}

void main() {
  final mia = BankAccount('Mia', 100);
  final omar = BankAccount('Omar', 20);

  print(mia.transferTo(omar, 60));
  print(mia.transferTo(omar, 60));
  print('Mia: ${mia.balance}, Omar: ${omar.balance}');
}
