# Solutions · 5.3 Try it yourself

| Task | What changed in [`start_screen.dart`](lib/start_screen.dart) |
|---|---|
| Pick your own icon | `Icons.bolt` → `Icons.psychology` |
| Try another accent colour | the circle uses `Colors.tealAccent` instead of amber |
| An outlined button | `FilledButton.icon` → `OutlinedButton.icon`, with a teal outline (`side:`) and teal text |

**`onPressed: null` → disabled:** change `onPressed` to `null` and save. The button turns grey and ignores taps. Put the function back to wake it up.

Run it: copy `lib/` into your project and hot restart (`main.dart` didn't change, so a hot reload is enough after the first run).
