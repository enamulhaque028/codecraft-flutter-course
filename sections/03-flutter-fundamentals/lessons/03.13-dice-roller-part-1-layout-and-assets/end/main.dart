import 'package:material_ui/material_ui.dart';

import 'gradient_container.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GradientContainer(
          colors: [Color(0xFF4A148C), Color(0xFF1A237E)],
        ),
      ),
    ),
  );
}
