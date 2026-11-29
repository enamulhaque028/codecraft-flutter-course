void main() {
  var isMember = true;
  var extras = ['Gift wrap', 'Bookmark'];

  var cart = [
    'Dune',
    'Cosmos',
    if (isMember) 'Free coffee ☕',
    for (var extra in extras) '+ $extra',
    ...['Receipt'],
  ];

  print(cart);
}
