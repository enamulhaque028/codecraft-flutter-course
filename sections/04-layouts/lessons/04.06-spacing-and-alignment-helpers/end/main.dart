import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Product')),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: .start,
            spacing: 8,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.amber,
                  child: const Align(
                    alignment: Alignment(0.8, -0.8),
                    child: Icon(Icons.favorite, color: Colors.red, size: 32),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Wireless Noise Cancelling Headphones Pro',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              Row(
                children: [
                  const Text('\$129', style: TextStyle(fontSize: 18)),
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    color: Colors.green,
                    child: const Text('-20%', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
              Align(
                alignment: .centerRight,
                child: FractionallySizedBox(
                  widthFactor: 0.5,
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('Add to cart'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
