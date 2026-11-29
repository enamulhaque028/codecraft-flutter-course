class BankAccount {
  String owner;
  double balance;

  BankAccount(this.owner, this.balance);
}

void main() {
  var account = BankAccount('Mia', 100);
  account.balance = -5000;
  print('${account.owner} has \$${account.balance}');
}
