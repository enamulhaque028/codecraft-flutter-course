String letterGrade(double avg) => switch (avg) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _ => 'F',
    };

void main() {
  print(letterGrade(91.25));
  print(letterGrade(73.75));
  print(letterGrade(56.0));
}
