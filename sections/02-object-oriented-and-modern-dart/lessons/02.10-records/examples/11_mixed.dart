void main() {
  (String, {int age}) mia = ('Mia', age: 29);
  print(mia.$1);
  print(mia.age);

  (String name, int score) best = ('Omar', 98);
  print('${best.$1} scored ${best.$2}');
}
