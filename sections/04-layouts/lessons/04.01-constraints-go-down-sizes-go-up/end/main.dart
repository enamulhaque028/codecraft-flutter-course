import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Constraints')),
        body: Center(
          child: Container(
            width: 200,
            color: Colors.teal,
            child: const Text(
              'Constraints go down, sizes go up!',
              style: TextStyle(fontSize: 26, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
