import 'package:material_ui/material_ui.dart';

class ProgressHeader extends StatelessWidget {
  const ProgressHeader({super.key, required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          'Question $current of $total',
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: current / total,
          color: Colors.amber,
          backgroundColor: Colors.white10,
        ),
      ],
    );
  }
}
