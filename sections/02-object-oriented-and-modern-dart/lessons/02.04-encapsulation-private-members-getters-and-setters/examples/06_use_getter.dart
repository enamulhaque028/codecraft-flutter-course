import 'account.dart';

void main() {
  var account = BankAccount('Mia');
  account.deposit(250);
  account.withdraw(40);

  print('Balance: ${account.balance}');
  print('Empty? ${account.isEmpty}');
}
