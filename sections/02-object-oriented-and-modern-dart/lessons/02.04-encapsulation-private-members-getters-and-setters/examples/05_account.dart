class BankAccount {
  final String owner;
  double _balance = 0;

  BankAccount(this.owner);

  double get balance => _balance;
  bool get isEmpty => _balance == 0;

  void deposit(double amount) {
    if (amount <= 0) {
      print('❌ Deposit must be positive');
      return;
    }
    _balance += amount;
  }

  bool withdraw(double amount) {
    if (amount > _balance) {
      print('❌ Not enough money for \$$amount');
      return false;
    }
    _balance -= amount;
    return true;
  }
}
