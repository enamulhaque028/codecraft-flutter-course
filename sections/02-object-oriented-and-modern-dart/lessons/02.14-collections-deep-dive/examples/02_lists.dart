void main() {
  var tasks = ['Write code', 'Test', 'Deploy'];
  tasks.insert(1, 'Review');
  tasks.addAll(['Celebrate', 'Sleep']);
  tasks.remove('Sleep');

  print(tasks);
  print(tasks.indexOf('Test'));
  print(tasks.contains('Deploy'));
  print(tasks.sublist(1, 3));
  print(tasks.reversed.toList());
}
