void main() {
  var squares = List.generate(6, (i) => i * i);
  print(squares);

  var menu = ['Tea', 'Coffee', 'Juice'];
  for (final (index, item) in menu.indexed) {
    print('${index + 1}. $item');
  }

  menu.removeWhere((item) => item.startsWith('J'));
  print(menu);
}
