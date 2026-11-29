void main() {
  String? nickname;
  print('Hi, ${nickname ?? 'friend'}!');

  nickname ??= 'Ace';
  print('Hi, $nickname!');
}
