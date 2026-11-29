enum Weekday {
  mon, tue, wed, thu, fri, sat, sun;

  bool get isWeekend => switch (this) {
        sat || sun => true,
        _ => false,
      };

  Weekday get next => values[(index + 1) % values.length];
}

void main() {
  print(Weekday.fri.isWeekend);
  print(Weekday.sun.isWeekend);
  print(Weekday.sun.next);
}
