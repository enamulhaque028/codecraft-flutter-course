void main() {
  var tags = {'dart', 'flutter', 'mobile'};
  tags.add('dart');
  tags.add('ui');

  print(tags);
  print(tags.length);
  print(tags.contains('flutter'));
}
