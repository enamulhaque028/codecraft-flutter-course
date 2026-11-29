extension DateTools on DateTime {
  bool get isWeekend =>
      weekday == DateTime.saturday || weekday == DateTime.sunday;

  int daysUntil(DateTime other) => other.difference(this).inDays;
}

void main() {
  final today = DateTime(2026, 11, 18);
  final saturday = DateTime(2026, 11, 21);
  final newYear = DateTime(2027, 1, 1);

  print('Today weekend? ${today.isWeekend}');
  print('Saturday weekend? ${saturday.isWeekend}');
  print('Days until new year: ${today.daysUntil(newYear)}');
}
