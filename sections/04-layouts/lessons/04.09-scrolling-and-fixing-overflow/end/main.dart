import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Reviews')),
        body: Column(
          crossAxisAlignment: .start,
          children: [
            const Text(
              'Reviews',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  for (final color in [Colors.red, Colors.amber, Colors.green, Colors.blue, Colors.purple])
                    Container(width: 100, margin: const EdgeInsets.all(4), color: color),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text('Review ${index + 1}: Great sound!'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
