sealed class PaymentEvent {
  final double amount;
  PaymentEvent(this.amount);
}

class CardPaid extends PaymentEvent {
  final String last4;
  CardPaid(super.amount, this.last4);
}

class CashPaid extends PaymentEvent {
  CashPaid(super.amount);
}

class Refunded extends PaymentEvent {
  final String reason;
  Refunded(super.amount, this.reason);
}

String summary(PaymentEvent event) => switch (event) {
      CardPaid(:final amount, :final last4) => '💳 $amount paid by card •••• $last4',
      CashPaid(:final amount) => '💵 $amount paid in cash',
      Refunded(:final amount, :final reason) => '↩️ $amount refunded ($reason)',
    };

void main() {
  final events = [CardPaid(40, '4242'), CashPaid(15), Refunded(10, 'cold coffee')];
  var balance = 0.0;
  for (final event in events) {
    print(summary(event));
    balance += event is Refunded ? -event.amount : event.amount;
  }
  print('Balance: $balance');
}
