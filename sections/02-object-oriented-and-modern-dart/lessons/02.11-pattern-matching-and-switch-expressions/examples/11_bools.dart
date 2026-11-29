String screenFor(bool loggedIn, bool premium) => switch ((loggedIn, premium)) {
      (false, _) => 'Login screen',
      (true, false) => 'Home, with an upgrade banner',
      (true, true) => 'Home, premium ✨',
    };

void main() {
  print(screenFor(false, true));
  print(screenFor(true, false));
  print(screenFor(true, true));
}
