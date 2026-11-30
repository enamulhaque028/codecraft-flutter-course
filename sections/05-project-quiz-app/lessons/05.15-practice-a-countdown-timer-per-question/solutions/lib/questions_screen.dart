import 'dart:async';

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
  var secondsLeft = 10;
  Timer? timer;
  late List<String> shuffled;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    secondsLeft = 10;
    shuffled = questions[currentIndex].shuffledAnswers;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsLeft == 1) {
        answerQuestion('No answer');
      } else {
        setState(() {
          secondsLeft--;
        });
      }
    });
  }

  void answerQuestion(String answer) {
    widget.onSelectAnswer(answer);
    if (currentIndex == questions.length - 1) {
      return;
    }
    setState(() {
      currentIndex++;
    });
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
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
          Row(
            children: [
              Expanded(
                child: Text(
                  'Question ${currentIndex + 1} of ${questions.length}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
              Text(
                '⏱ $secondsLeft s',
                style: TextStyle(
                  color: secondsLeft <= 3
                      ? Colors.redAccent
                      : Colors.amber,
                  fontWeight: .bold,
                ),
              ),
            ],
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
          for (final (i, answer) in shuffled.indexed)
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
