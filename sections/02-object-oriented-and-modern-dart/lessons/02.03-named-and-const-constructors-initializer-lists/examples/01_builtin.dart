void main() {
  var meeting = Duration(hours: 1, minutes: 30);
  var newYear = DateTime.utc(2027, 1, 1);
  var today = DateTime(2026, 11, 18);
  var christmas = DateTime.parse('2026-12-25');

  print(meeting);
  print(newYear);
  print(christmas.difference(today).inDays);
}
