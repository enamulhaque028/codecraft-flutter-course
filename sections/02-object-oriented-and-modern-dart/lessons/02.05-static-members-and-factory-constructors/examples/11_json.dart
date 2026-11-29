class Product {
  final String name;
  final double price;

  Product({required this.name, required this.price});

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );
  }
}

void main() {
  var json = {'name': 'Coffee', 'price': 4};
  var coffee = Product.fromJson(json);
  print('${coffee.name}: ${coffee.price}');
}
