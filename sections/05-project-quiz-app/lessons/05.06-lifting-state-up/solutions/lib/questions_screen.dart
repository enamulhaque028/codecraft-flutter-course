import 'package:material_ui/material_ui.dart';

import 'widgets/answer_button.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key, required this.onBack});

  final void Function() onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
        children: [
          Align(
            alignment: .centerLeft,
            child: TextButton.icon(
              onPressed: onBack,
              style: TextButton.styleFrom(foregroundColor: Colors.white70),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Back'),
            ),
          ),
          const Text(
            'Question 1 of 6',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(
            value: 1 / 6,
            color: Colors.amber,
            backgroundColor: Colors.white10,
          ),
          const SizedBox(height: 32),
          const Text(
            'Which widget places its children side by side?',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: .bold),
          ),
          const SizedBox(height: 32),
          AnswerButton(letter: 'A', text: 'Row', onTap: () {}),
          const SizedBox(height: 12),
          AnswerButton(letter: 'B', text: 'Column', onTap: () {}),
          const SizedBox(height: 12),
          AnswerButton(letter: 'C', text: 'Stack', onTap: () {}),
          const SizedBox(height: 12),
          AnswerButton(letter: 'D', text: 'ListView', onTap: () {}),
        ],
      ),
    );
  }
}
