import 'package:material_ui/material_ui.dart';

import 'questions_screen.dart';
import 'start_screen.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFF1E1B4B),
        body: QuestionsScreen(),
      ),
    ),
  );
}
