import 'dart:async';

class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer(this.delay);

  void run(void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }
}

Future<void> main() async {
  final search = Debouncer(Duration(milliseconds: 300));

  for (final text in ['f', 'fl', 'flu', 'flut', 'flutter']) {
    print('typed: $text');
    search.run(() => print('🔎 searching for "$text"'));
    await Future.delayed(Duration(milliseconds: 100));
  }
  await Future.delayed(Duration(milliseconds: 400));
}
