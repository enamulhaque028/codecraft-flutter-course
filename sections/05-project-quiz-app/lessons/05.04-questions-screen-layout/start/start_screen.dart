import 'package:material_ui/material_ui.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          const CircleAvatar(
            radius: 64,
            backgroundColor: Colors.amber,
            child: Icon(Icons.bolt, size: 72, color: Colors.black),
          ),
          const SizedBox(height: 40),
          const Text(
            'Flutter Quiz',
            style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: .bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Six quick questions. How much do you know?',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 40),
          FilledButton.icon(
            onPressed: () {
              debugPrint('Start quiz tapped');
            },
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
