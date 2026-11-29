# Solution · 5.2 Try it yourself

**Task:** add two questions of your own, with the right answer first, then hot restart and check that the app says **8 questions loaded**.

What changed: only [`lib/data/questions.dart`](lib/data/questions.dart). Two new `QuizQuestion`s at the end of the list, each with the right answer at index 0.

Why a **hot restart**? The list is read in `main()`, and `main()` only runs when the app starts. Hot reload doesn't run it again.

Expected debug console (last two lines):

```
Which widget lets you place one widget on top of another? → Stack
Where do you start a timer that a StatefulWidget needs? → initState()
```
