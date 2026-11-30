import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
import 'widgets/answer_button.dart';

class QuestionsScreen extends StatefulWidget {
  const QuestionsScreen({super.key});

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  var currentIndex = 0;

  void answerQuestion() {
    setState(() {
      currentIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentIndex];
    final progress = (currentIndex + 1) / questions.length;
    final percent = (progress * 100).round();
    final isLast = currentIndex == questions.length - 1;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Question ${currentIndex + 1} of ${questions.length}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
              Text(
                '$percent%',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
            color: isLast ? Colors.green : Colors.amber,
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
                onTap: answerQuestion,
              ),
            ),
        ],
      ),
    );
  }
}
