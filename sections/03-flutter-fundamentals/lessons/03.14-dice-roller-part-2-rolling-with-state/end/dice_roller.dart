import 'dart:math';

import 'package:material_ui/material_ui.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() => _DiceRollerState();
}

class _DiceRollerState extends State<DiceRoller> {
  int left = 2;
  int right = 5;
  int rolls = 0;
  final history = <int>[];

  void rollDice() {
    setState(() {
      left = randomizer.nextInt(6) + 1;
      right = randomizer.nextInt(6) + 1;
      rolls++;
      history.insert(0, left + right);
      if (history.length > 5) {
        history.removeLast();
      }
    });
    print('Roll $rolls: $left + $right = ${left + right}');
  }

  @override
  Widget build(BuildContext context) {
    const white = TextStyle(color: Colors.white, fontSize: 24);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/dice-$left.png', width: 140),
            const SizedBox(width: 16),
            Image.asset('assets/images/dice-$right.png', width: 140),
          ],
        ),
        const SizedBox(height: 24),
        Text('Total: ${left + right}', style: white.copyWith(fontSize: 40)),
        if (left == right)
          const Text('🎉 Doubles!', style: TextStyle(color: Colors.amber, fontSize: 28)),
        Text('Rolls: $rolls', style: white),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: [
            for (final total in history) Chip(label: Text('$total')),
          ],
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: rollDice,
          icon: const Icon(Icons.casino),
          label: const Text('Roll dice', style: TextStyle(fontSize: 24)),
        ),
      ],
    );
  }
}
