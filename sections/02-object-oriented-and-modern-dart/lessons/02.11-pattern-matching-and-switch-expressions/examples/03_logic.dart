String greeting(int hour) => switch (hour) {
      >= 5 && < 12 => 'Good morning',
      >= 12 && < 18 => 'Good afternoon',
      >= 18 && < 22 => 'Good evening',
      _ => 'Good night',
    };

String dayType(String day) => switch (day) {
      'Sat' || 'Sun' => 'Weekend 🎉',
      _ => 'Weekday',
    };

void main() {
  print(greeting(9));
  print(greeting(20));
  print(dayType('Sun'));
  print(dayType('Tue'));
}
