class Logger {
  static final _cache = <String, Logger>{};
  final String name;

  Logger._internal(this.name) {
    print('🆕 Creating logger: $name');
  }

  factory Logger(String name) {
    return _cache.putIfAbsent(name, () => Logger._internal(name));
  }

  void log(String message) => print('[$name] $message');
}

void main() {
  var a = Logger('network');
  var b = Logger('network');
  var c = Logger('database');

  a.log('Request sent');
  c.log('Saved');
  print(identical(a, b));
}
