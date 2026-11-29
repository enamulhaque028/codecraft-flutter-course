import 'dart:async';

void main() {
  final ticks = Stream.periodic(Duration(milliseconds: 200), (i) => i);
  late StreamSubscription<int> subscription;

  subscription = ticks.listen((i) {
    print('Received $i');
    if (i == 3) {
      subscription.cancel();
      print('Cancelled: no more events');
    }
  });
}
