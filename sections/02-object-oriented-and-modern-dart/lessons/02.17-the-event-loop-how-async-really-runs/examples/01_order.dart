import 'dart:async';

void main() {
  print('A');
  Future(() => print('B'));
  scheduleMicrotask(() => print('C'));
  Future.delayed(Duration.zero, () => print('D'));
  print('E');
}
