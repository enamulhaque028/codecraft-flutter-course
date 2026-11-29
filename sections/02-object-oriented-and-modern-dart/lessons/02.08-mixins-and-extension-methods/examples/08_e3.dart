extension on String? {
  bool get isNullOrBlank => this == null || this!.trim().isEmpty;
}

void main() {
  String? nickname;
  print(nickname.isNullOrBlank);
  print('   '.isNullOrBlank);
  print('Mia'.isNullOrBlank);
}
