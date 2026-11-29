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
