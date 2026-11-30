import 'package:material_ui/material_ui.dart';

class SummaryItem extends StatelessWidget {
  const SummaryItem({
    super.key,
    required this.number,
    required this.question,
    required this.chosen,
    required this.correct,
  });

  final int number;
  final String question;
  final String chosen;
  final String correct;

  @override
  Widget build(BuildContext context) {
    final isRight = chosen == correct;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: .start,
        spacing: 12,
        children: [
          Icon(
            isRight ? Icons.check_circle : Icons.cancel,
            color: isRight
                ? Colors.greenAccent
                : Colors.redAccent,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  '$number. $question',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: .bold,
                  ),
                ),
                Text(
                  'You: $chosen',
                  style: const TextStyle(color: Colors.white70),
                ),
                if (!isRight)
                  Text(
                    'Answer: $correct',
                    style: const TextStyle(
                      color: Colors.greenAccent,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
