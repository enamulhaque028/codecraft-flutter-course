# Solution · 5.11 Try it yourself

**Task:** count the right answers as they come in, inside `chooseAnswer`, and print the score so far. In our data the right answer is always `answers[0]`.

**A score field:** in [`quiz.dart`](lib/quiz.dart), next to the list:

```dart
final List<String> selectedAnswers = [];
var score = 0;
```

**Which question was this?** Here's the trick. *Before* we add the answer, `selectedAnswers.length` is the index of the question that was just answered. Zero answers so far means this was question `0`:

```dart
void chooseAnswer(String answer) {
  final question = questions[selectedAnswers.length];
  if (answer == question.answers[0]) {
    score++;
  }

  selectedAnswers.add(answer);
  debugPrint(
    'Score so far: $score of ${selectedAnswers.length}',
  );
  ...
}
```

The order matters. If you `add` first, the length is already one too big, and on the last answer `questions[6]` crashes with a RangeError.

We compare against `question.answers[0]`, the original list, not the shuffled one on screen. That's the payoff from 5.9: the shuffle never touched the original.

The score isn't in `setState`, because nothing on screen shows it yet. It's only printed. In 5.12 we'll work it out on the results screen instead.

Files: [`quiz.dart`](lib/quiz.dart)
