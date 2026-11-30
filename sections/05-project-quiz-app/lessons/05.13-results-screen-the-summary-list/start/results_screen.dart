import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key, required this.chosenAnswers});

  final List<String> chosenAnswers;

  List<({String question, String correct, String chosen})>
  get summary {
    return [
      for (final (i, answer) in chosenAnswers.indexed)
        (
          question: questions[i].text,
          correct: questions[i].answers[0],
          chosen: answer,
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final data = summary;
    final score = data
        .where((item) => item.chosen == item.correct)
        .length;

    return Center(
      child: Text(
        'You got $score of ${questions.length} right!',
        style: const TextStyle(color: Colors.white, fontSize: 22),
      ),
    );
  }
}
