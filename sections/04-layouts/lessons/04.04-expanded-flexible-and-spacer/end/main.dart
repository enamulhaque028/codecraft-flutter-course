import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Messages')),
        body: Column(
          children: [
            Container(height: 100, color: Colors.red),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(color: Colors.green),
              ),
            ),
            Container(height: 60, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
