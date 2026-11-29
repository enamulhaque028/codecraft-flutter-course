void main() {
  var capitals = {
    'France': 'Paris',
    'Japan': 'Tokyo',
  };

  capitals['Bangladesh'] = 'Dhaka';
  capitals['Japan'] = 'TOKYO';
  capitals.remove('France');

  print(capitals);
  print(capitals.length);
  print(capitals['Brazil']);
}
