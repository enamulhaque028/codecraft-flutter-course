# Solution · 5.9 Try it yourself

**Task:** print `question.answers` right after shuffling the copy, and check that the original order never changes. Then rewrite the getter in one line, with a cascade.

**The print:** in [`questions_screen.dart`](lib/questions_screen.dart) I keep the shuffled list in a variable, so I can print it next to the original:

```dart
final shuffled = question.shuffledAnswers;
debugPrint('Shuffled copy: $shuffled');
debugPrint('Original:      ${question.answers}');
```

Hot reload a few times. The first line changes every time, the second one is always `[Row, Column, Stack, ListView]`. The right answer stays at index 0, which is exactly what we'll rely on later to score the quiz.

The `for` loop then uses `shuffled.indexed`, so the buttons show the same order you just printed.

**The one-line getter:** in [`quiz_question.dart`](lib/models/quiz_question.dart):

```dart
List<String> get shuffledAnswers => List.of(answers)..shuffle();
```

`shuffle()` returns `void`, so `List.of(answers).shuffle()` would give you nothing back. The cascade `..` calls `shuffle()` on the copy, then hands back *the copy itself*. Same three lines as before, just in one.

Files: [`models/quiz_question.dart`](lib/models/quiz_question.dart) · [`questions_screen.dart`](lib/questions_screen.dart)
