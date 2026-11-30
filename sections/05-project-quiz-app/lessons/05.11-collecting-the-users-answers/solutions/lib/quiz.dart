import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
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
  final List<String> selectedAnswers = [];
  var score = 0;

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen.questions;
    });
  }

  void chooseAnswer(String answer) {
    final question = questions[selectedAnswers.length];
    if (answer == question.answers[0]) {
      score++;
    }

    selectedAnswers.add(answer);
    debugPrint('Answers so far: $selectedAnswers');
    debugPrint(
      'Score so far: $score of ${selectedAnswers.length}',
    );

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = QuizScreen.results;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screen = switch (activeScreen) {
      QuizScreen.start => StartScreen(switchScreen),
      QuizScreen.questions => QuestionsScreen(
        onSelectAnswer: chooseAnswer,
      ),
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
