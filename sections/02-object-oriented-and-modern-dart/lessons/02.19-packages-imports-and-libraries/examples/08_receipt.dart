import 'package:intl/intl.dart';

void main() {
  final prices = {'Coffee': 3.5, 'Bagel': 2.25, 'Gift card': 50.0};
  final money = NumberFormat.currency(locale: 'en_US', symbol: '৳');
  final today = DateTime(2026, 11, 18);

  print('Receipt · ${DateFormat('EEEE, d MMM y').format(today)}');
  prices.forEach((item, price) {
    print('${item.padRight(10)} ${money.format(price)}');
  });

  final total = prices.values.reduce((a, b) => a + b);
  print('${'Total'.padRight(10)} ${money.format(total)}');
}
