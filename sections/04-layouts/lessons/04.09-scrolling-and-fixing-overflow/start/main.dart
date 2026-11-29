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
          spacing: 12,
          children: [
            Container(height: 260, color: Colors.amber),
            const Text(
              'Wireless Headphones',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'These headphones block out the noise of busy streets, trains, and noisy cafés, so you can focus on your music, your podcast, or simply enjoy the quiet.',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'The battery lasts up to forty hours on a single charge, and ten minutes of charging gives you five more hours of listening when you are in a hurry.',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'Soft memory foam cushions keep them comfortable all day long, and they fold flat to fit into the small travel case that comes in the box.',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'Touch controls on the right ear cup let you pause, skip songs, and answer calls, and a quick double tap turns noise cancelling on or off.',
              style: TextStyle(fontSize: 18),
            ),
            const Text(
              'They connect to two devices at once, so you can move from your laptop to your phone without pairing them again every single time.',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
