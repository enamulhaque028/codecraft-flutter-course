import 'package:material_ui/material_ui.dart';

import 'data/questions.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(
    this.onStart, {
    super.key,
    this.bestScore = 0,
  });

  final void Function() onStart;
  final int bestScore;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          const CircleAvatar(
            radius: 64,
            backgroundColor: Colors.amber,
            child: Icon(
              Icons.bolt,
              size: 72,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 40),
          const Text(
            'Flutter Quiz',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: .bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Six quick questions. How much do you know?',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          if (bestScore > 0) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '🏆 Best score: $bestScore of ${questions.length}',
                style: const TextStyle(
                  color: Colors.amber,
                  fontWeight: .bold,
                ),
              ),
            ),
          ],
          const SizedBox(height: 40),
          FilledButton.icon(
            onPressed: onStart,
            style: FilledButton.styleFrom(
              backgroundColor: Colors.amber,
              foregroundColor: Colors.black,
            ),
            icon: const Icon(Icons.play_arrow),
            label: const Text('Start quiz'),
          ),
        ],
      ),
    );
  }
}
