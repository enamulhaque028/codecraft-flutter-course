# Solution · 5.15 Extra challenges

**Task:** turn the clock red in the last three seconds. Show "No answer" in grey on the results screen. And add a best score banner on the start screen.

**1. Red clock:** in [`questions_screen.dart`](lib/questions_screen.dart). The style depends on `secondsLeft` now, so it can't be `const` any more:

```dart
style: TextStyle(
  color: secondsLeft <= 3
      ? Colors.redAccent
      : Colors.amber,
  fontWeight: .bold,
),
```

`setState` already runs every second, so the colour updates for free.

**2. "No answer" in grey:** in [`widgets/summary_item.dart`](lib/widgets/summary_item.dart). The timer sends the text `'No answer'`, so the item can check for it:

```dart
final isSkipped = chosen == 'No answer';

Text(
  'You: $chosen',
  style: TextStyle(
    color: isSkipped ? Colors.grey : Colors.white70,
    fontStyle: isSkipped ? .italic : .normal,
  ),
),
```

It still counts as wrong and still shows the right answer. It just looks different from a wrong pick. If you'd rather not type `'No answer'` in two files, make it a `const` and import it in both.

**3. Best score banner:** the best score has to outlive one round, and the results and start screens both come and go. So it lives in the one widget that stays: Quiz. In [`quiz.dart`](lib/quiz.dart), when the last answer comes in:

```dart
var score = 0;
for (final (i, chosen) in selectedAnswers.indexed) {
  if (chosen == questions[i].answers[0]) {
    score++;
  }
}

setState(() {
  if (score > bestScore) {
    bestScore = score;
  }
  activeScreen = QuizScreen.results;
});
```

Then it goes down to the start screen:

```dart
QuizScreen.start => StartScreen(
  switchScreen,
  bestScore: bestScore,
),
```

[`start_screen.dart`](lib/start_screen.dart) shows a small rounded banner only when there's something to show, with `if (bestScore > 0) ...[ ... ]`.

To actually *see* the start screen again, I brought in the **Start screen** button from the 5.14 try-it (`goHome` plus an `onHome` callback). It's in memory only, so a full restart of the app resets it. Saving it to disk is a later topic.

Files: [`questions_screen.dart`](lib/questions_screen.dart) · [`widgets/summary_item.dart`](lib/widgets/summary_item.dart) · [`quiz.dart`](lib/quiz.dart) · [`start_screen.dart`](lib/start_screen.dart) · [`results_screen.dart`](lib/results_screen.dart)
