# Solution · 5.14 Try it yourself

**Task:** make Try again go back to the start screen instead. Then add a second button on the results screen, so the user can pick: start screen, or straight back to the questions.

**Two methods in Quiz:** in [`quiz.dart`](lib/quiz.dart). Both clear the answers, they only differ in where they go:

```dart
void goHome() {
  setState(() {
    selectedAnswers.clear();
    activeScreen = QuizScreen.start;
  });
}

void restartQuiz() {
  setState(() {
    selectedAnswers.clear();
    activeScreen = QuizScreen.questions;
  });
}
```

Going to the start screen is just a different enum value. That was the first part of the task. Then I kept `restartQuiz` for the second button.

**One callback each:** [`results_screen.dart`](lib/results_screen.dart) gets two fields instead of one:

```dart
final void Function() onHome;
final void Function() onRestart;
```

and Quiz passes both down:

```dart
QuizScreen.results => ResultsScreen(
  chosenAnswers: selectedAnswers,
  onHome: goHome,
  onRestart: restartQuiz,
),
```

The results screen doesn't know *what* home or restart means. It only says "this button was tapped", and Quiz decides. Same "data down, events up" pattern as `onStart`.

**The buttons:** a `Row` with a quiet `TextButton` for **Start screen** and an amber `FilledButton` for **Try again**, so the more likely choice stands out.

Files: [`quiz.dart`](lib/quiz.dart) · [`results_screen.dart`](lib/results_screen.dart)
