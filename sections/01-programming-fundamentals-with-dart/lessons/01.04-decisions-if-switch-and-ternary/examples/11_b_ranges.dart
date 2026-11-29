void main() {
  var age = 15;

  var group = switch (age) {
    < 13 => 'child',
    < 20 => 'teenager',
    _ => 'adult',
  };

  print('You are a $group.');
}
