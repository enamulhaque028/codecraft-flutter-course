void main() {
  const daysInWeek = 7;
  final currentYear = DateTime.now().year;
  var mood = 'curious';

  print('$daysInWeek days, $currentYear, feeling $mood');
  mood = 'excited';
  print('Now feeling $mood');
}
