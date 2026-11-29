import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

const people = [
  (name: 'Ava Brown', role: 'Designer'),
  (name: 'Leo Khan', role: 'Developer'),
  (name: 'Mia Chen', role: 'Manager'),
  (name: 'Omar Ali', role: 'Developer'),
  (name: 'Sara Lee', role: 'Marketing'),
  (name: 'Tom Fox', role: 'Support'),
  (name: 'Zoe Park', role: 'Sales'),
  (name: 'Ravi Das', role: 'Designer'),
];

const roles = ['Designer', 'Developer', 'Manager', 'Marketing', 'Support', 'Sales'];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Team')),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                spacing: 8,
                children: [
                  for (final role in roles) Chip(
                    avatar: const Icon(Icons.tag),
                    label: Text(role),
                    onDeleted: () {},
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: people.length,
                itemBuilder: (context, index) {
                  final person = people[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(child: Text(person.name[0])),
                      title: Text(person.name),
                      subtitle: Text(person.role),
                      trailing: const Icon(Icons.chevron_right),
                      selected: index == 0,
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
