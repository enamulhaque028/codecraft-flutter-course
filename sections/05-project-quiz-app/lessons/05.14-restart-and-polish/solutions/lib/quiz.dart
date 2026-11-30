import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
import 'questions_screen.dart';
import 'results_screen.dart';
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

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen.questions;
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      setState(() {
        activeScreen = QuizScreen.results;
      });
    }
  }

  void goHome() {
    setState(() {
      selectedAnswers.clear();
      activeScreen = QuizScreen.start;
    });
  }

  void restartQuiz() {
    setState(() {
      selectedAnswers.clear();
      activeScreen = QuizScreen.questions;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = switch (activeScreen) {
      QuizScreen.start => StartScreen(switchScreen),
      QuizScreen.questions => QuestionsScreen(
        onSelectAnswer: chooseAnswer,
      ),
      QuizScreen.results => ResultsScreen(
        chosenAnswers: selectedAnswers,
        onHome: goHome,
        onRestart: restartQuiz,
      ),
    };

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(brightness: .dark),
      home: Scaffold(
        backgroundColor: const Color(0xFF1E1B4B),
        body: SafeArea(child: screen),
      ),
    );
  }
}
