void main() {
  List<String>? coupons;
  var savedCoupons = ['WELCOME10'];

  print(['Dune', ...?coupons]);
  print(['Dune', ...?savedCoupons]);
}
