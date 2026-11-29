void main() {
  var scores = [92, 85, 78, 64];
  var [best, second, ...rest] = scores;
  print('Best: $best, second: $second, others: $rest');

  var {'city': city, 'country': country} = {'city': 'Dhaka', 'country': 'Bangladesh'};
  print('$city, $country');
}
