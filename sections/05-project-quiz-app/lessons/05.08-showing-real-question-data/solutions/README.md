# Solution · 5.8 Try it yourself

**Task:** show the question number as a big circle above the question, using the question's index. Then try both ways of building the answer buttons.

**The circle:** in [`questions_screen.dart`](lib/questions_screen.dart), `const index = 0;` picks the question, and a `CircleAvatar` shows `index + 1`. People count from one, lists from zero. Change `index` to `3` and both the circle and the question follow.

**Answers with a `for` loop** (in the solution code, gives you the index for the letters):

```dart
for (final (i, answer) in question.answers.indexed)
  Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: AnswerButton(letter: 'ABCD'[i], text: answer, onTap: () {}),
  ),
```

**Answers with a spread `map`** (no index, so you'd need another way to get the letters):

```dart
...question.answers.map(
  (answer) => AnswerButton(letter: '?', text: answer, onTap: () {}),
),
```

Use `map` when you only need the item; use the `for` loop with `.indexed` when you need its position too.
