import 'dart:async';
import 'dart:isolate';

int countPrimes(int limit) {
  var count = 0;
  for (var n = 2; n < limit; n++) {
    var prime = true;
    for (var d = 2; d * d <= n; d++) {
      if (n % d == 0) {
        prime = false;
        break;
      }
    }
    if (prime) count++;
  }
  return count;
}

Future<void> main() async {
  var ticks = 0;
  final timer = Timer.periodic(Duration(milliseconds: 100), (_) => ticks++);

  final primes = await Isolate.run(() => countPrimes(3000000));

  timer.cancel();
  print('Primes found: $primes');
  print('Timer still ticked $ticks times while we waited ✅');
}
