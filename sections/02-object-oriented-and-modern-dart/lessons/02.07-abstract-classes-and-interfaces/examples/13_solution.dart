abstract class PaymentMethod {
  String get name;
  double fee(double amount);

  double total(double amount) => amount + fee(amount);
}

class Card extends PaymentMethod {
  @override
  String get name => 'Card';

  @override
  double fee(double amount) => amount * 0.02;
}

class Cash extends PaymentMethod {
  @override
  String get name => 'Cash';

  @override
  double fee(double amount) => 0;
}

class Wallet extends PaymentMethod {
  @override
  String get name => 'Wallet';

  @override
  double fee(double amount) => (amount * 0.01).clamp(0.0, 2.0);
}

void main() {
  const price = 250.0;
  for (final method in [Card(), Cash(), Wallet()]) {
    print('${method.name}: ${method.total(price).toStringAsFixed(2)}');
  }
}
