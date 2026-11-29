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
        body: ListView.builder(
          itemCount: people.length,
          itemBuilder: (context, index) {
            final person = people[index];
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Text(person.name),
            );
          },
        ),
      ),
    );
  }
}
