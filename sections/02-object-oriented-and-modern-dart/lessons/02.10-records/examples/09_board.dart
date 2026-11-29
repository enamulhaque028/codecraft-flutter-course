void main() {
  final board = <(int, int), String>{
    (0, 0): '❌',
    (1, 1): '⭕',
    (2, 2): '❌',
  };

  for (var row = 0; row < 3; row++) {
    print([for (var col = 0; col < 3; col++) board[(row, col)] ?? '⬜'].join(' '));
  }
  print(board.containsKey((1, 1)));
}
