class BankAccount {
  final String owner;
  double _balance = 0;

  BankAccount(this.owner);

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

  void printBalance() => print('$owner: \$$_balance');
}

void main() {
  var account = BankAccount('Mia');
  account.deposit(100);
  account.withdraw(30);
  account.withdraw(500);
  account.deposit(-20);
  account.printBalance();
}
