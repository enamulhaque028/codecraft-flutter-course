import 'package:intl/intl.dart';
import 'package:library_tools/library_tools.dart';

void main() {
  final due = DateTime(2026, 11, 18);
  final fine = 1250.5;

  print(shelfLabel('Dune', 'Frank Herbert'));
  print(DateFormat('EEEE, d MMMM y').format(due));
  print(DateFormat.yMMMd().format(due));
  print(NumberFormat.currency(symbol: '\$').format(fine));
  print(NumberFormat.compact().format(2500000));
}
