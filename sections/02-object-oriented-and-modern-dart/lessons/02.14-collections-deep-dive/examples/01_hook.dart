void main() {
  final orders = [
    (customer: 'Mia', item: 'Coffee', price: 4.5),
    (customer: 'Omar', item: 'Cake', price: 6.0),
    (customer: 'Mia', item: 'Bagel', price: 3.0),
    (customer: 'Ava', item: 'Coffee', price: 4.5),
  ];

  final coffeeRevenue = orders
      .where((o) => o.item == 'Coffee')
      .map((o) => o.price)
      .fold<double>(0, (sum, price) => sum + price);

  print('Coffee revenue: $coffeeRevenue');
}
