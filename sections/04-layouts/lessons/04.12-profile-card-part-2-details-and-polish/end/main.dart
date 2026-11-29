import 'package:material_ui/material_ui.dart';

const skills = ['Flutter', 'Dart', 'Firebase', 'UI Design', 'REST APIs', 'Git', 'Testing', 'Figma'];

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(colorSchemeSeed: Colors.indigo, brightness: Brightness.dark),
      themeMode: ThemeMode.dark,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
                  Expanded(child: StatItem(value: '128', label: 'Posts')),
                  Container(width: 1, height: 40, color: Colors.black12),
                  Expanded(child: StatItem(value: '4.2k', label: 'Followers')),
                  Container(width: 1, height: 40, color: Colors.black12),
                  Expanded(child: StatItem(value: '310', label: 'Following')),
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
            const Card(
              margin: EdgeInsets.all(16),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: .start,
                  spacing: 8,
                  children: [
                    Text('About', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(
                      'I build mobile apps with Flutter and love clean, simple designs. '
                      'When I am not coding, I take photos of the city at night, '
                      'and teach Flutter to beginners on weekends.',
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final skill in skills) Chip(label: Text(skill)),
                ],
              ),
            ),
            const Card(
              margin: EdgeInsets.fromLTRB(16, 0, 16, 24),
              child: Column(
                children: [
                  ListTile(leading: Icon(Icons.email), title: Text('nadia@example.com')),
                  ListTile(leading: Icon(Icons.location_on), title: Text('Dhaka, Bangladesh')),
                  ListTile(leading: Icon(Icons.link), title: Text('nadia.dev')),
                  ListTile(leading: Icon(Icons.calendar_month), title: Text('Joined March 2021')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  const StatItem({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Text(label),
      ],
    );
  }
}
