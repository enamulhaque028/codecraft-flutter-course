import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: Align(
          alignment: Alignment.bottomLeft,
          child: Padding(
            padding: EdgeInsets.all(48),
            child: Text('Hello, Flutter!', style: TextStyle(fontSize: 32)),
          ),
        ),
      ),
    ),
  );
}
