import 'package:material_ui/material_ui.dart';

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
          Material(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(24),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  spacing: 14,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      child: Text('A'),
                    ),
                    Expanded(
                      child: Text(
                        'Row',
                        style: const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  spacing: 14,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      child: Text('B'),
                    ),
                    Expanded(
                      child: Text(
                        'Column',
                        style: const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  spacing: 14,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      child: Text('C'),
                    ),
                    Expanded(
                      child: Text(
                        'Stack',
                        style: const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  spacing: 14,
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.amber,
                      foregroundColor: Colors.black,
                      child: Text('D'),
                    ),
                    Expanded(
                      child: Text(
                        'ListView',
                        style: const TextStyle(color: Colors.white, fontSize: 17),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
