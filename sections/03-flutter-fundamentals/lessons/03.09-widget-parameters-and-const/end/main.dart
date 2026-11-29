import 'package:material_ui/material_ui.dart';

import 'widgets/product_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade100,
        appBar: AppBar(title: const Text('My Shop')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ProductCard(
                name: 'Wireless Headphones',
                price: 59,
                icon: Icons.headphones,
              ),
              SizedBox(height: 20),
              ProductCard(
                name: 'Smart Watch',
                price: 129,
                icon: Icons.watch,
                onSale: true,
              ),
              SizedBox(height: 20),
              ProductCard(name: 'Camera', price: 349.5, icon: Icons.photo_camera),
            ],
          ),
        ),
      ),
    );
  }
}
