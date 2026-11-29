String order(String drink, {String size = 'medium', bool iced = false}) {
  return '$size ${iced ? 'iced ' : ''}$drink';
}

void main() {
  print(order('latte', iced: true));
}
