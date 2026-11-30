import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
import 'widgets/summary_item.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.onHome,
    required this.onRestart,
  });

  final List<String> chosenAnswers;
  final void Function() onHome;
  final void Function() onRestart;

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

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 80, 24, 24),
      child: Column(
        children: [
          Stack(
            alignment: .center,
            children: [
              SizedBox(
                width: 120,
                height: 120,
                child: CircularProgressIndicator(
                  value: score / questions.length,
                  strokeWidth: 10,
                  color: Colors.amber,
                  backgroundColor: Colors.white10,
                ),
              ),
              Text(
                '$score/${questions.length}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: .bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'You got $score of ${questions.length} right!',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: data.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final item = data[index];
                return SummaryItem(
                  number: index + 1,
                  question: item.question,
                  chosen: item.chosen,
                  correct: item.correct,
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: .center,
            spacing: 12,
            children: [
              TextButton.icon(
                onPressed: onHome,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white70,
                ),
                icon: const Icon(Icons.home),
                label: const Text('Start screen'),
              ),
              FilledButton.icon(
                onPressed: onRestart,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black,
                ),
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
