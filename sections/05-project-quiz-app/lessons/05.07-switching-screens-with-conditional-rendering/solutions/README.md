# Solution · 5.7 Try it yourself

**Task:** add a fourth value to the enum, like `about`. Watch the switch complain, then handle the new case.

1. **Add the value:** `enum QuizScreen { start, questions, results, about }`.
2. **Watch it complain:** before handling it, the analyzer says *"The type 'QuizScreen' isn't exhaustively matched by the switch cases since it doesn't match the pattern 'QuizScreen.about'."* That's Dart protecting you.
3. **Handle it:** a new case in the switch expression, `QuizScreen.about => const Center(…)`.

To reach the new screen, the start screen got an **About** button with an `onAbout` callback, and Quiz got a `showAbout()` method. That's the same "data down, events up" pattern as `onStart`.

Files: [`quiz.dart`](lib/quiz.dart) · [`start_screen.dart`](lib/start_screen.dart)

**Bonus:** the about screen has no way back yet. Give it a back button with an `onBack` callback, exactly like the try-it in lesson 5.6.
