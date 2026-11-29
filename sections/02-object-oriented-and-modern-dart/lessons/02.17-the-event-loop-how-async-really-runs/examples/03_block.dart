import 'dart:async';

void main() {
  final watch = Stopwatch()..start();
  var ticks = 0;

  Timer.periodic(Duration(milliseconds: 100), (timer) {
    ticks++;
    print('tick $ticks at ${watch.elapsedMilliseconds ~/ 100 * 100} ms');
    if (ticks == 4) timer.cancel();
  });

  Future.delayed(Duration(milliseconds: 150), () {
    print('😰 heavy work starts');
    while (watch.elapsedMilliseconds < 1000) {}
    print('😮‍💨 heavy work ends at ${watch.elapsedMilliseconds ~/ 100 * 100} ms');
  });
}
