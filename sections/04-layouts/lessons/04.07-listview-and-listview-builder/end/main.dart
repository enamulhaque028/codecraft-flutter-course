import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

Widget item(int i) {
  print('creating item $i');
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Item $i', style: const TextStyle(fontSize: 20)),
  );
}

const fruits = ['🍎 Apple', '🍌 Banana', '🍒 Cherry', '🥥 Coconut', '🍇 Grapes', '🥝 Kiwi', '🍋 Lemon', '🥭 Mango', '🍊 Orange', '🍑 Peach', '🍐 Pear', '🍍 Pineapple'];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Fruits')),
        body: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.all(8),
          itemCount: fruits.length,
          itemBuilder: (context, index) => Padding(
            padding: const EdgeInsets.all(16),
            child: Text(fruits[index], style: const TextStyle(fontSize: 20)),
          ),
          separatorBuilder: (context, index) => const VerticalDivider(),
        ),
      ),
    );
  }
}
