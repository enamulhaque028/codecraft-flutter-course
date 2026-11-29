void main() {
  final orders = [
    (customer: 'Mia', item: 'Coffee', price: 4.5),
    (customer: 'Omar', item: 'Cake', price: 6.0),
    (customer: 'Mia', item: 'Bagel', price: 3.0),
    (customer: 'Ava', item: 'Coffee', price: 4.5),
  ];

  final totals = <String, double>{};
  for (final order in orders) {
    totals.update(order.customer, (t) => t + order.price, ifAbsent: () => order.price);
  }
  print(totals);

  final top = totals.entries.reduce((a, b) => a.value >= b.value ? a : b);
  print('Top spender: ${top.key} (${top.value})');
  print('Items sold: ${orders.map((o) => o.item).toSet()}');
}
