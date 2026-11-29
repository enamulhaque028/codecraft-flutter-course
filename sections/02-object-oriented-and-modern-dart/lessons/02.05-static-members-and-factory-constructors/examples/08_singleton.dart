class AppSettings {
  AppSettings._();

  static final instance = AppSettings._();

  String theme = 'light';
  double textScale = 1.0;
}

void main() {
  AppSettings.instance.theme = 'dark';

  final settings = AppSettings.instance;
  print(settings.theme);
  print(identical(settings, AppSettings.instance));
}
