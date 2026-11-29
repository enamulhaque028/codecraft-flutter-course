class InsufficientFundsException implements Exception {
  final double needed;
  InsufficientFundsException(this.needed);

  @override
  String toString() => 'Not enough money: you need \$${needed.toStringAsFixed(2)} more';
}

class Wallet {
  double _balance = 20;

  void pay(double amount) {
    if (amount > _balance) {
      throw InsufficientFundsException(amount - _balance);
    }
    _balance -= amount;
    print('Paid \$$amount, left: \$$_balance');
  }
}

void main() {
  final wallet = Wallet();
  try {
    wallet.pay(12);
    wallet.pay(15);
    wallet.pay(1);
  } on InsufficientFundsException catch (e) {
    print('❌ $e');
  }
}
