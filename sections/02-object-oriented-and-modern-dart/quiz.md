# Section 2 quiz · Object-Oriented & Modern Dart

Every question from the videos. Answer first, then open the box to check.

## 2.1 Why objects? Classes & instances

**1. What does this print?**

- A) Untitled
- B) Dune
- C) null
- D) An error

<details><summary>Show the answer</summary>

**B) Dune** — a and b point to the same object

</details>

## 2.2 Constructors

**2. What does this print?**

- A) 0
- B) 1
- C) null
- D) An error

<details><summary>Show the answer</summary>

**A) 0** — toppings defaults to an empty list

</details>

## 2.3 Named & const constructors, initializer lists

**3. What does this print?**

- A) true
- B) false
- C) An error
- D) null

<details><summary>Show the answer</summary>

**A) true** — Equal const objects are the same object

</details>

## 2.4 Encapsulation: private members, getters & setters

**4. From main.dart, which line is an error?**

- A) account.balance
- B) account.deposit(5)
- C) account._balance = 0
- D) account.isEmpty

<details><summary>Show the answer</summary>

**C) account._balance = 0** — Private members are invisible outside their file

</details>

## 2.5 Static members & factory constructors

**5. What does this print?**

- A) 3 2 1
- B) 2 2 1
- C) 3 3 3
- D) 1 2 1

<details><summary>Show the answer</summary>

**A) 3 2 1** — total is shared, mine is per object

</details>

## 2.6 Inheritance

**6. What does this print?**

- A) ...
- B) Woof
- C) An error
- D) null

<details><summary>Show the answer</summary>

**B) Woof** — The object is a Dog, so Dog's sound() runs

</details>

## 2.7 Abstract classes & interfaces

**7. In Dart, a class can…**

- A) extend 1, implement 1
- B) extend 1, implement many
- C) extend many, implement 1
- D) extend many, implement many

<details><summary>Show the answer</summary>

**B) extend 1, implement many** — One parent, but any number of interfaces

</details>

## 2.8 Mixins & extension methods

**8. What does this print?**

- A) A
- B) B
- C) AB
- D) An error

<details><summary>Show the answer</summary>

**B) B** — The last mixin wins

</details>

## 2.9 Enhanced enums

**9. What does this print?**

- A) 3
- B) 4
- C) 5
- D) 6

<details><summary>Show the answer</summary>

**C) 5** — large.index is 2, there are 3 values

</details>

## 2.10 Records

**10. What does this print?**

- A) true
- B) false
- C) An error
- D) null

<details><summary>Show the answer</summary>

**A) true** — Named fields: order doesn't matter

</details>

## 2.11 Pattern matching & switch expressions

**11. What does this print?**

- A) empty
- B) one
- C) pair
- D) many

<details><summary>Show the answer</summary>

**C) pair** — Two equal values match the guarded pair case

</details>

## 2.12 Sealed classes

**12. You add a new subclass to a sealed class. What happens?**

- A) Nothing
- B) A crash at runtime
- C) Switches without it fail to compile
- D) Dart adds a default case

<details><summary>Show the answer</summary>

**C) Switches without it fail to compile** — Exhaustiveness is checked at compile time

</details>

## 2.13 Generics

**13. What happens?**

- A) Prints [1, 2, 3, 4.5]
- B) A compile error
- C) Prints [1, 2, 3, 4]
- D) A crash at runtime

<details><summary>Show the answer</summary>

**B) A compile error** — items is inferred as List<int>

</details>

## 2.14 Collections deep dive

**14. What does this print?**

- A) [10, 30]
- B) [20, 40]
- C) [2, 4]
- D) [10, 20, 30, 40]

<details><summary>Show the answer</summary>

**B) [20, 40]** — Keep the even numbers, then times ten

</details>

## 2.15 Exceptions & error handling

**15. What does this print?**

- A) A B C D
- B) A C D
- C) A B D
- D) A D

<details><summary>Show the answer</summary>

**A) A B C D** — catch runs, finally always runs, then the program continues

</details>

## 2.16 Futures & async/await

**16. What's the order?**

- A) A B C D
- B) A C B D
- C) A C D B
- D) A B D C

<details><summary>Show the answer</summary>

**B) A C B D** — B waits for the event loop; D waits for the await

</details>

## 2.17 The event loop: how async really runs

**17. What's the order?**

- A) A B C D E
- B) A E C B D
- C) A C E B D
- D) A E B C D

<details><summary>Show the answer</summary>

**B) A E C B D** — Sync first, then microtasks, then events

</details>

## 2.18 Streams

**18. What does this print?**

- A) 6
- B) 12
- C) 3
- D) [2, 4, 6]

<details><summary>Show the answer</summary>

**B) 12** — Doubled: 2 + 4 + 6 = 12

</details>

## 2.19 Packages, imports & libraries

**19. Which file lists your project's dependencies?**

- A) main.dart
- B) pubspec.yaml
- C) pubspec.lock
- D) README.md

<details><summary>Show the answer</summary>

**B) pubspec.yaml** — pubspec.yaml lists them; the lock file pins exact versions

</details>

## 2.20 Library Manager, part 1: models & sealed results

**20. Why does borrow() return a sealed LoanResult instead of a bool?**

- A) It's faster
- B) Callers must handle every outcome, with its data
- C) It uses less memory
- D) Dart requires it

<details><summary>Show the answer</summary>

**B) Callers must handle every outcome, with its data** — Each outcome is typed, and the switch must cover all of them

</details>
