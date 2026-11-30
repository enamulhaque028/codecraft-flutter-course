import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
import 'widgets/answer_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer,
  });

  final void Function(String answer) onSelectAnswer;

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentIndex = 0;

  void answerQuestion(String answer) {
    widget.onSelectAnswer(answer);
    setState(() {
      currentIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentIndex];

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
        children: [
          Text(
            'Question ${currentIndex + 1} of ${questions.length}',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (currentIndex + 1) / questions.length,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
            color: Colors.amber,
            backgroundColor: Colors.white10,
          ),
          const SizedBox(height: 32),
          Text(
            question.text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: .bold,
            ),
          ),
          const SizedBox(height: 32),
          for (final (i, answer)
              in question.shuffledAnswers.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AnswerButton(
                letter: 'ABCD'[i],
                text: answer,
                onTap: () => answerQuestion(answer),
              ),
            ),
        ],
      ),
    );
  }
}
