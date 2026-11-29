import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

const ingredients = ['200 g dark chocolate', '3 eggs', '150 g sugar', '100 g butter'];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Recipe')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 12,
            children: [
              const Text(
                'Chocolate Cake',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const Text('Rich, moist and ready in under an hour.'),
              Row(
                spacing: 8,
                children: [
                  const CircleAvatar(radius: 14, child: Text('M')),
                  const Text('by Chef Mia'),
                ],
              ),
              Row(
                spacing: 6,
                children: [
                  const Icon(Icons.star),
                  const Text('4.8'),
                  const Icon(Icons.timer),
                  const Text('45 min'),
                  const Icon(Icons.people),
                  const Text('8 servings'),
                  const Icon(Icons.local_fire_department),
                  const Text('520'),
                ],
              ),
              const Text(
                'Ingredients',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              for (final item in ingredients)
                Row(
                  spacing: 8,
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green),
                    Text(item),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
