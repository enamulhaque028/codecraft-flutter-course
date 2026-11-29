extension TimerFormat on Duration {
  String get mmss {
    final minutes = inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

void main() {
  print(Duration(seconds: 75).mmss);
  print(Duration(minutes: 4, seconds: 5).mmss);
  print(Duration(seconds: 9).mmss);
}
