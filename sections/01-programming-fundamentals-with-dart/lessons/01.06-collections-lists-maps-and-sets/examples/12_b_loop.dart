void main() {
  var prices = {'coffee': 3.5, 'tea': 2.0, 'cake': 4.25};

  for (var entry in prices.entries) {
    print('${entry.key}: \$${entry.value}');
  }
}
