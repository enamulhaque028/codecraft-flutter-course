class Ticket {
  static int _nextId = 1;
  static int get issued => _nextId - 1;

  final int id;
  final String event;

  Ticket(this.event) : id = _nextId++;

  factory Ticket.vip(String event) => Ticket('⭐ VIP · $event');

  @override
  String toString() => 'Ticket #$id: $event';
}

void main() {
  print(Ticket('Flutter Meetup'));
  print(Ticket.vip('Flutter Meetup'));
  print(Ticket('Dart Workshop'));
  print('Issued: ${Ticket.issued}');
}
