// The same idea, in a Flutter widget:
class Greeting extends StatelessWidget {
  const Greeting({super.key, required this.name, this.emoji = '👋'});

  final String name;
  final String emoji;
  ...
}

// and using it:
Greeting(name: 'Mia')
