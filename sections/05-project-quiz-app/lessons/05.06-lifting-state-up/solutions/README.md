# Solution · 5.6 Try it yourself

**Task:** add a back button to the questions screen, with an `onBack` callback, so it returns to the start screen. Quiz owns the state, so Quiz needs a second method.

| Where | What |
|---|---|
| [`questions_screen.dart`](lib/questions_screen.dart) | a required `onBack` parameter (`void Function()`), and a `TextButton.icon` "Back" whose `onPressed` is `onBack` |
| [`quiz.dart`](lib/quiz.dart) | a new method `goBack()`: `setState`, and `activeScreen` becomes `StartScreen(switchScreen)` again |
| [`quiz.dart`](lib/quiz.dart) | `switchScreen()` now creates `QuestionsScreen(onBack: goBack)`, passing the remote down |

Same pattern as the start button: **data down, events up**. The questions screen doesn't know what "back" means. It just calls the function Quiz gave it.
