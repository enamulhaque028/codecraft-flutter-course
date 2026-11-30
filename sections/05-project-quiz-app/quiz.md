# Section 5 quiz · Project: Quiz App

Every question from the videos. Answer first, then open the box to check.

## 5.2 Planning screens & the data model

**1. You're about to build a quiz app. Before you write a single widget, what should you decide first?**

- A) The colours
- B) The screens and the data
- C) The font
- D) The app icon

<details><summary>Show the answer</summary>

**B) The screens and the data** — screens + data first; looks come later

</details>

**2. In our data, where is the right answer for each question?**

- A) In a separate index field
- B) Always the first answer
- C) Marked with a star
- D) In the questions screen

<details><summary>Show the answer</summary>

**B) Always the first answer** — answers[0] is always right — we shuffle before showing

</details>

## 5.3 The start screen

**3. You wrap a Text in a Column, inside a Center, and the text jumps to the top. Why?**

- A) Center is broken
- B) The Column takes all the height
- C) Text can't be centred
- D) You forgot a SizedBox

<details><summary>Show the answer</summary>

**B) The Column takes all the height** — a Column is greedy → mainAxisSize: .min

</details>

## 5.4 Questions screen layout

**4. Our answer tile uses Material + InkWell. What does InkWell add?**

- A) The rounded corners
- B) The colour
- C) Taps and the ripple effect
- D) The padding

<details><summary>Show the answer</summary>

**C) Taps and the ripple effect** — Material = surface · InkWell = tap + ripple

</details>

## 5.5 A reusable answer button: from copy-paste to a component

**5. Which of these should be a parameter of AnswerButton?**

- A) The corner radius
- B) The answer text
- C) The background colour
- D) The padding

<details><summary>Show the answer</summary>

**B) The answer text** — parameter = what changes from copy to copy

</details>

## 5.6 Lifting state up

**6. Why did `Widget activeScreen = StartScreen(switchScreen);` fail?**

- A) StartScreen isn't imported
- B) Methods can't be used while fields are being set up
- C) switchScreen is private
- D) Widgets can't be stored in variables

<details><summary>Show the answer</summary>

**B) Methods can't be used while fields are being set up** — use initState (or late) to reach methods after the object exists

</details>

## 5.7 Switching screens with conditional rendering

**7. Why is an enum safer than a string for the active screen?**

- A) Enums are faster
- B) A typo becomes a compile error
- C) Strings can't be compared
- D) Enums use less memory

<details><summary>Show the answer</summary>

**B) A typo becomes a compile error** — fixed list of values + exhaustive switch

</details>

## 5.8 Showing real question data

**8. Why did `question.answers.map(...)` fail inside `children: [ ]`?**

- A) map needs an index
- B) map returns one Iterable, not separate widgets
- C) AnswerButton isn't a Widget
- D) children can't hold buttons

<details><summary>Show the answer</summary>

**B) map returns one Iterable, not separate widgets** — spread it: ...list.map(…) — or use a for loop

</details>

## 5.9 Shuffling answers (copy, don't mutate)

**9. Our quiz stores the right answer first. On screen, it's always A. What's the simplest fix?**

- A) Tell users to read carefully
- B) Shuffle the answers before showing them
- C) Store the answers backwards
- D) Hide the letters

<details><summary>Show the answer</summary>

**B) Shuffle the answers before showing them** — shuffle — but carefully

</details>

**10. Why did `question.answers.shuffle()` crash?**

- A) shuffle needs a seed
- B) The list is const, so it can't be changed
- C) Strings can't be shuffled
- D) There are only four answers

<details><summary>Show the answer</summary>

**B) The list is const, so it can't be changed** — const lists are unmodifiable → shuffle a copy

</details>

## 5.10 Moving through questions

**11. A list has 6 items. currentIndex is 6. What happens on `questions[currentIndex]`?**

- A) You get the last item
- B) You get null
- C) A RangeError
- D) It wraps to the first item

<details><summary>Show the answer</summary>

**C) A RangeError** — valid indexes: 0 … length − 1

</details>

## 5.11 Collecting the user's answers

**12. onTap wants `void Function()`. answerQuestion takes a String. How do you connect them?**

- A) onTap: answerQuestion
- B) onTap: answerQuestion(answer)
- C) onTap: () => answerQuestion(answer)
- D) onTap: answerQuestion.answer

<details><summary>Show the answer</summary>

**C) onTap: () => answerQuestion(answer)** — wrap it: a no-parameter function that calls yours

</details>

## 5.12 Results screen: building summary data

**13. `data.where((item) => item.chosen == item.correct).length` — what does it give?**

- A) The list of wrong answers
- B) The number of right answers
- C) The first right answer
- D) true or false

<details><summary>Show the answer</summary>

**B) The number of right answers** — where = filter · length = count

</details>

## 5.13 Results screen: the summary list

**14. A ListView sits directly in a Column and shows nothing: 'unbounded height'. The fix?**

- A) Wrap the ListView in Expanded
- B) Wrap the Column in a ListView
- C) Add more items
- D) Use a Row instead

<details><summary>Show the answer</summary>

**A) Wrap the ListView in Expanded** — Expanded gives the list a real height

</details>

## 5.14 Restart & polish

**15. `final List<String> answers = [];` — how do you empty it?**

- A) answers = [];
- B) answers.clear();
- C) answers = null;
- D) You can't empty a final list

<details><summary>Show the answer</summary>

**B) answers.clear();** — final: same list forever — but its contents can change

</details>

## 5.15 Practice: a countdown timer per question

**16. A screen starts a Timer.periodic in initState. Where must it be cancelled?**

- A) In build
- B) In dispose
- C) In setState
- D) It cancels itself

<details><summary>Show the answer</summary>

**B) In dispose** — start in initState → stop in dispose

</details>
