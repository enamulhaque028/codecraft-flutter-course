class Money {
  final int cents;

  const Money(this.cents);
  const Money.zero() : this(0);
  Money.dollars(double amount) : cents = (amount * 100).round();

  @override
  String toString() => '\$${(cents / 100).toStringAsFixed(2)}';
}

void main() {
  const empty = Money.zero();
  var coffee = Money.dollars(3.5);
  var lunch = Money(1299);

  print(empty);
  print(coffee);
  print(lunch);
  print(Money(coffee.cents + lunch.cents));
}
