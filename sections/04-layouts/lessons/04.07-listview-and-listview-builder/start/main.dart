import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

Widget item(int i) {
  print('creating item $i');
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Item $i', style: const TextStyle(fontSize: 20)),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('List')),
        body: Column(
          children: [
            for (var i = 1; i <= 40; i++) item(i),
          ],
        ),
      ),
    );
  }
}
