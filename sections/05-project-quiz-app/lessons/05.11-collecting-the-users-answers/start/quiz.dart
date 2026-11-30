import 'package:material_ui/material_ui.dart';

import 'questions_screen.dart';
import 'start_screen.dart';

enum QuizScreen { start, questions, results }

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {
  var activeScreen = QuizScreen.start;

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen.questions;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = switch (activeScreen) {
      QuizScreen.start => StartScreen(switchScreen),
      QuizScreen.questions => const QuestionsScreen(),
      QuizScreen.results => const Center(
        child: Text(
          'Results soon!',
          style: TextStyle(color: Colors.white, fontSize: 28),
        ),
      ),
    };

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFF1E1B4B),
        body: screen,
      ),
    );
  }
}
