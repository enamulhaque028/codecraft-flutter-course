import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';
import 'widgets/answer_button.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const index = 0;
    final question = questions[index];

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
        children: [
          Text(
            'Question 1 of ${questions.length}',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(
            value: 1 / 6,
            color: Colors.amber,
            backgroundColor: Colors.white10,
          ),
          const SizedBox(height: 32),
          Align(
            alignment: .centerLeft,
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
              child: Text('${index + 1}', style: const TextStyle(fontWeight: .bold)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            question.text,
            style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: .bold),
          ),
          const SizedBox(height: 32),
          for (final (i, answer) in question.answers.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AnswerButton(
                letter: 'ABCD'[i],
                text: answer,
                onTap: () {},
              ),
            ),
        ],
      ),
    );
  }
}
