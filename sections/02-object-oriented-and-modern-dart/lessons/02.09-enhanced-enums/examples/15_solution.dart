enum CoffeeSize {
  small(250, 2.5),
  medium(350, 3.0),
  large(500, 3.8);

  const CoffeeSize(this.ml, this.price);

  final int ml;
  final double price;

  String get label => '${name[0].toUpperCase()}${name.substring(1)}';
  double get pricePer100ml => price / ml * 100;
}

void main() {
  for (final size in CoffeeSize.values) {
    print('${size.label.padRight(7)} ${size.ml} ml  \$${size.price.toStringAsFixed(2)}');
  }

  final best = CoffeeSize.values
      .reduce((a, b) => a.pricePer100ml < b.pricePer100ml ? a : b);
  print('Best value: ${best.label}');
}
