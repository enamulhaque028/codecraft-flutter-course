void main() {
  var names = ['mia', 'omar', 'lena'];
  names.forEach((name) => print('Hi, $name'));

  var capitalised = names.map((n) => n[0].toUpperCase() + n.substring(1));
  print(capitalised.toList());
}
