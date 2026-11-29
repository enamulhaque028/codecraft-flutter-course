import 'dart:async';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showClock = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lifecycle')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showClock) const ClockBox(),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                setState(() {
                  showClock = !showClock;
                });
              },
              child: Text(showClock ? 'Hide clock' : 'Show clock'),
            ),
          ],
        ),
      ),
    );
  }
}

class ClockBox extends StatefulWidget {
  const ClockBox({super.key});

  @override
  State<ClockBox> createState() => _ClockBoxState();
}

class _ClockBoxState extends State<ClockBox> {
  int seconds = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    print('initState: the clock is born');
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      print('tick ${seconds + 1}');
      setState(() {
        seconds++;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    print('dispose: the clock is removed');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('build: $seconds s');
    return Text('⏱ $seconds s', style: const TextStyle(fontSize: 64));
  }
}
