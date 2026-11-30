# Solution · 5.12 Try it yourself

**Task:** count the wrong answers too, without a second `where`. Then show a different message for six out of six.

**Wrong answers:** every answer is either right or wrong, so there's nothing new to search for. In [`results_screen.dart`](lib/results_screen.dart):

```dart
final score = data
    .where((item) => item.chosen == item.correct)
    .length;
final wrong = data.length - score;
```

One pass over the list, then plain maths. A second `where` with `!=` would give the same number, just with twice the work.

**A perfect score:** one boolean, then pick the text:

```dart
final isPerfect = score == questions.length;

Text(
  isPerfect
      ? 'Perfect score! 🎉'
      : 'You got $score of ${questions.length} right!',
),
```

The two texts sit in a `Column` with `mainAxisSize: .min`, so they stay centred together, with `$wrong wrong` underneath.

**To test it:** tap the answer that was first in the list for every question (`Row`, `Rebuilds the widget`, …). The buttons are shuffled, so read them, don't just tap A.

Files: [`results_screen.dart`](lib/results_screen.dart)
