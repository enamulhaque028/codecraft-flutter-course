void main() {
  var shopping = ['milk', 'eggs', 'bread'];

  shopping.add('apples');
  shopping.insert(0, 'coffee');
  shopping.remove('eggs');
  shopping[1] = 'oat milk';

  print(shopping);
}
