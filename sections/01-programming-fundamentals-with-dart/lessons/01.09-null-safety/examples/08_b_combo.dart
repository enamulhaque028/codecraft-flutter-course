void main() {
  String? coupon;
  var code = coupon?.toUpperCase() ?? 'NO COUPON';
  print(code);

  coupon = 'save10';
  code = coupon?.toUpperCase() ?? 'NO COUPON';
  print(code);
}
