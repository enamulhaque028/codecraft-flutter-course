class Pizza {
  final String size;
  final List<String> toppings;
  final bool extraCheese;

  Pizza({required this.size, this.toppings = const [], this.extraCheese = false});

  void describe() {
    var top = toppings.isEmpty ? 'plain' : toppings.join(', ');
    var cheese = extraCheese ? ' + extra cheese' : '';
    print('$size pizza: $top$cheese');
  }
}

void main() {
  Pizza(size: 'Small').describe();
  Pizza(size: 'Large', toppings: ['olives', 'mushrooms'], extraCheese: true).describe();
}
