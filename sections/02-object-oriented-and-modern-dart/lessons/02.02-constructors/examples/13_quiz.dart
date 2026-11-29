class Pizza {
  final String size;
  final List<String> toppings;

  Pizza({required this.size, this.toppings = const []});
}

void main() {
  var p = Pizza(size: 'large');
  print(p.toppings.length);
}
