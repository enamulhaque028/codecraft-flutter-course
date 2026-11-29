import 'package:material_ui/material_ui.dart';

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
        appBar: AppBar(title: const Text('Text & Icon')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home, size: 64),
                Icon(Icons.home_outlined, size: 64),
                Icon(Icons.home_rounded, size: 64),
                Icon(Icons.home_sharp, size: 64),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
