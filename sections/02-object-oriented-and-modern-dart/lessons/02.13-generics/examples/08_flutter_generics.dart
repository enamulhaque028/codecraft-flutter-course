List<Widget> children = [Text('Hi'), Icon(Icons.star)];

Future<List<Book>> loadBooks() async { ... }

class _CounterPageState extends State<CounterPage> { ... }

final counter = ValueNotifier<int>(0);

StreamBuilder<List<Message>>(stream: chat.messages, builder: ...)
