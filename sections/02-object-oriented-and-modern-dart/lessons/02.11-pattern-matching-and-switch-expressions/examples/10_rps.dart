enum Move { rock, paper, scissors }

String play(Move me, Move you) => switch ((me, you)) {
      (Move.rock, Move.scissors) || (Move.paper, Move.rock) || (Move.scissors, Move.paper) => '🎉 I win',
      _ when me == you => '🤝 Draw',
      _ => '😅 You win',
    };

void main() {
  print(play(Move.rock, Move.scissors));
  print(play(Move.paper, Move.paper));
  print(play(Move.rock, Move.paper));
}
