import 'package:material_ui/material_ui.dart';

import 'widgets/answer_button.dart';
import 'widgets/progress_header.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
        children: [
          const ProgressHeader(current: 1, total: 6),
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
