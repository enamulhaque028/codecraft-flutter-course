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
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ProductCard(),
              const SizedBox(height: 24),
              const ProductCard(),
              const SizedBox(height: 24),
              const ProductCard(),
            ],
          ),
        ),
      ),
    );
  }
}
