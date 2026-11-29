# Section 1 quiz · Programming Fundamentals with Dart

Every question from the videos. Answer first, then open the box to check.

## 1.1 Your first program & variables

**1. What does this program print?**

- A) A B C
- B) A C
- C) Just C
- D) An error

<details><summary>Show the answer</summary>

**B) A C** — Commented-out lines don't run

</details>

**2. What does this print?**

- A) 5
- B) 7
- C) 14
- D) 12

<details><summary>Show the answer</summary>

**C) 14** — a = 5 → 7 → 14

</details>

## 1.2 Types, final & const

**3. What does this print?**

- A) int
- B) double
- C) String
- D) num

<details><summary>Show the answer</summary>

**B) double** — / always gives a double

</details>

**4. A user's name is typed at sign-up and never changes after. var, final or const?**

- A) var
- B) final
- C) const
- D) dynamic

<details><summary>Show the answer</summary>

**B) final** — Known at run time, then never changes

</details>

## 1.3 Operators & strings

**5. What does this print?**

- A) 4
- B) 5
- C) 8
- D) 13

<details><summary>Show the answer</summary>

**B) 5** — % and * before +: 1 + 4

</details>

**6. What does this print?**

- A) DART 4
- B) dart 4
- C) dart 5
- D) An error

<details><summary>Show the answer</summary>

**B) dart 4** — Strings never change: store the result

</details>

## 1.4 Decisions: if, switch & ternary

**7. What does this print?**

- A) Hot
- B) Warm
- C) Cold
- D) Warm and Cold

<details><summary>Show the answer</summary>

**B) Warm** — First true condition wins, then Dart stops

</details>

**8. What does this print?**

- A) Amazing
- B) Good
- C) Meh
- D) Nothing

<details><summary>Show the answer</summary>

**B) Good** — 4 matches the 4 || 3 pattern

</details>

## 1.5 Loops: for, while, break & continue

**9. How many numbers does this print?**

- A) 3
- B) 4
- C) 9
- D) 10

<details><summary>Show the answer</summary>

**B) 4** — 0, 3, 6, 9

</details>

**10. What does this print?**

- A) Nothing
- B) 5
- C) 3 4
- D) 5 6 7

<details><summary>Show the answer</summary>

**B) 5** — do-while always runs once

</details>

## 1.6 Collections: lists, maps & sets

**11. What does this print?**

- A) [3, 1, 2, 4]
- B) [1, 2, 4]
- C) [3, 1, 2]
- D) [1, 2]

<details><summary>Show the answer</summary>

**B) [1, 2, 4]** — add 4 at the end, removeAt(0) drops the 3

</details>

**12. What does this print?**

- A) 6
- B) 3
- C) 1
- D) An error

<details><summary>Show the answer</summary>

**B) 3** — Duplicates are dropped: {1, 2, 3}

</details>

## 1.7 Functions & parameters

**13. What does this print?**

- A) 6
- B) 9
- C) 12
- D) An error

<details><summary>Show the answer</summary>

**C) 12** — twice(3) is 6, twice(6) is 12

</details>

**14. What does this print?**

- A) medium latte
- B) medium iced latte
- C) iced latte
- D) An error

<details><summary>Show the answer</summary>

**B) medium iced latte** — size uses its default, iced is set

</details>

## 1.8 Scope, arrows & functions as values

**15. What does this print?**

- A) 1
- B) 2
- C) 10
- D) 11

<details><summary>Show the answer</summary>

**C) 10** — add() changes its own local count

</details>

**16. What does this print?**

- A) [3, 7, 2, 5]
- B) [3, 7, 5]
- C) [7, 5]
- D) [cat, giraffe, zebra]

<details><summary>Show the answer</summary>

**B) [3, 7, 5]** — where drops 'ox', map turns words into lengths

</details>

## 1.9 Null safety

**17. What does this print?**

- A) null
- B) 100
- C) An error
- D) 0

<details><summary>Show the answer</summary>

**B) 100** — steps is null, so ?? gives 0, plus 100

</details>

**18. What does this print?**

- A) null
- B) 0
- C) -1
- D) An error

<details><summary>Show the answer</summary>

**C) -1** — city?.length is null, ?? gives -1

</details>

## 1.10 Project: Grade Calculator

**19. What does letterGrade(80) return?**

- A) A
- B) B
- C) C
- D) An error

<details><summary>Show the answer</summary>

**B) B** — 80 isn't >= 90, but it is >= 80

</details>
