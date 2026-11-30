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
  var bestScore = 0;

  void switchScreen() {
    setState(() {
      activeScreen = QuizScreen.questions;
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswers.add(answer);

    if (selectedAnswers.length == questions.length) {
      var score = 0;
      for (final (i, chosen) in selectedAnswers.indexed) {
        if (chosen == questions[i].answers[0]) {
          score++;
        }
      }

      setState(() {
        if (score > bestScore) {
          bestScore = score;
        }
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
      QuizScreen.start => StartScreen(
        switchScreen,
        bestScore: bestScore,
      ),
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
