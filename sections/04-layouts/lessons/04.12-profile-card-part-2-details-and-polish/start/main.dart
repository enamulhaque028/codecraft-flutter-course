import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: .center,
            children: [
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.indigo, Colors.teal]),
                ),
              ),
              const Positioned(
                bottom: -50,
                child: CircleAvatar(
                  radius: 54,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          const Text(
            'Nadia Rahman',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const Text('Flutter Developer · Dhaka', style: TextStyle(color: Colors.grey)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    children: [
                      Text('128', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('Posts'),
                    ],
                  ),
                ),
                Container(width: 1, height: 40, color: Colors.black12),
                const Expanded(
                  child: Column(
                    children: [
                      Text('4.2k', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('Followers'),
                    ],
                  ),
                ),
                Container(width: 1, height: 40, color: Colors.black12),
                const Expanded(
                  child: Column(
                    children: [
                      Text('310', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      Text('Following'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.person_add),
                    label: const Text('Follow'),
                  ),
                ),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.message),
                    label: const Text('Message'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
