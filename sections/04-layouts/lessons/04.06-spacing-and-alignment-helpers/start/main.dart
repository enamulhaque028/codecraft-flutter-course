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
        body: Column(
          crossAxisAlignment: .start,
          spacing: 8,
          children: [
            Container(height: 200, color: Colors.amber),
            const Text(
              'Wireless Headphones',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text('\$129', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
