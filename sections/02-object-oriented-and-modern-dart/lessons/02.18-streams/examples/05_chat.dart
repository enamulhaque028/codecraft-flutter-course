import 'dart:async';

class ChatRoom {
  final _controller = StreamController<String>.broadcast();

  Stream<String> get messages => _controller.stream;

  void send(String from, String text) => _controller.add('$from: $text');

  void close() => _controller.close();
}

Future<void> main() async {
  final room = ChatRoom();
  room.messages.listen((m) => print('📱 Mia sees    $m'));
  room.messages.listen((m) => print('💻 Omar sees   $m'));

  room.send('Ava', 'Hi everyone!');
  room.send('Omar', 'Hey Ava 👋');
  await Future.delayed(Duration.zero);
  room.close();
}
