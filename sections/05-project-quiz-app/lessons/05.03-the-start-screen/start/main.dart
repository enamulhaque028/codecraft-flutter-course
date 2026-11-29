import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';

void main() {
  for (final question in questions) {
    debugPrint('${question.text} → ${question.answers[0]}');
  }

  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(child: Text('${questions.length} questions loaded')),
      ),
    ),
  );
}
