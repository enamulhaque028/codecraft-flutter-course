import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const OneCodebaseApp());

class OneCodebaseApp extends StatelessWidget {
  const OneCodebaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF7C3AED)),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var _likes = 3;

  String get _platform {
    if (kIsWeb) return 'a web browser';
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS => 'iOS',
      TargetPlatform.android => 'Android',
      _ => defaultTargetPlatform.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width.round();
    return Scaffold(
      appBar: AppBar(title: const Text('One codebase')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(24),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.flutter_dash, size: 96, color: Color(0xFF02569B)),
                const SizedBox(height: 16),
                Text('Hello from Flutter!', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('Running on $_platform · $width px wide'),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => setState(() => _likes++),
                  icon: const Icon(Icons.favorite),
                  label: Text('$_likes likes'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
