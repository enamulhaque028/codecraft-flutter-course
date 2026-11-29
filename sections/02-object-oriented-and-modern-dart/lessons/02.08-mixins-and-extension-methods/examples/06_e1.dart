extension StringTools on String {
  String capitalize() =>
      isEmpty ? this : this[0].toUpperCase() + substring(1);

  bool get isPalindrome {
    final clean = toLowerCase().replaceAll(' ', '');
    return clean == clean.split('').reversed.join();
  }
}

void main() {
  print('flutter'.capitalize());
  print('race car'.isPalindrome);
  print('dart'.isPalindrome);
}
