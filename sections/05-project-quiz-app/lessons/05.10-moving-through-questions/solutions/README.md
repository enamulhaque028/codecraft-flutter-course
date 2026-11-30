# Solution · 5.10 Try it yourself

**Task:** show the progress as a percentage next to the counter, like 17%. Then make the bar turn from amber to green on the last question, and watch out for off by one.

**Work it out once:** at the top of `build` in [`questions_screen.dart`](lib/questions_screen.dart), I compute the values one time and use them in both places:

```dart
final progress = (currentIndex + 1) / questions.length;
final percent = (progress * 100).round();
final isLast = currentIndex == questions.length - 1;
```

On the first question that's `1 / 6`, about `0.1667`, and `.round()` turns `16.67` into `17`. The bar's `value` now just uses `progress`.

**The percentage:** the counter becomes a `Row`. The counter goes in an `Expanded`, so the percentage gets pushed to the right edge:

```dart
Row(
  children: [
    Expanded(
      child: Text(
        'Question ${currentIndex + 1} of ${questions.length}',
      ),
    ),
    Text('$percent%'),
  ],
),
```

**Green on the last question:**

```dart
color: isLast ? Colors.green : Colors.amber,
```

**The off by one:** `currentIndex` starts at `0`, so the last question has index `5`, not `6`. That's why it's `questions.length - 1`. With `currentIndex == questions.length` the bar would never turn green, because by then there's no question left to show.

Files: [`questions_screen.dart`](lib/questions_screen.dart)
