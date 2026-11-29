# Section 3 quiz · Flutter Fundamentals

Every question from the videos. Answer first, then open the box to check.

## 3.1 How Flutter works

**1. When you scroll a list, how many new pictures does Flutter paint every second?**

- A) One
- B) Ten
- C) About sixty to a hundred and twenty
- D) Only when you stop

<details><summary>Show the answer</summary>

**C) About sixty to a hundred and twenty** — A new frame every 8–16 ms: that's what feels smooth

</details>

**2. Which of the three trees works out sizes and positions?**

- A) Widget tree
- B) Element tree
- C) Render tree
- D) Family tree

<details><summary>Show the answer</summary>

**C) Render tree** — RenderObjects do layout and painting — the real building

</details>

## 3.2 Creating a project & the folder tour

**3. A brand new Flutter project: how many files does flutter create write?**

- A) Five
- B) Twenty
- C) Seventy-five
- D) Over a thousand

<details><summary>Show the answer</summary>

**C) Seventy-five** — 75 files — and you'll spend most of your time in just one folder

</details>

**4. You want to use a new package in your app. Which file do you change?**

- A) main.dart
- B) pubspec.yaml
- C) pubspec.lock
- D) analysis_options.yaml

<details><summary>Show the answer</summary>

**B) pubspec.yaml** — pubspec.yaml is the shopping list — the lock file is written for you

</details>

## 3.3 Building an app from scratch

**5. This whole app is one line inside main. What will it show?**

- A) “Hello” in the middle
- B) A blank white screen
- C) A red error screen
- D) It won't even compile

<details><summary>Show the answer</summary>

**C) A red error screen** — It compiles fine — but Text doesn't know which way to read

</details>

**6. Which change needs a hot restart instead of a hot reload?**

- A) A new text inside build
- B) A new colour inside build
- C) A change inside main
- D) A new print inside build

<details><summary>Show the answer</summary>

**C) A change inside main** — main runs only once, at startup

</details>

## 3.4 Scaffold, AppBar & Center

**7. How many named slots does a Scaffold have, ready for you to fill?**

- A) Just one: body
- B) Three
- C) About five
- D) More than ten

<details><summary>Show the answer</summary>

**D) More than ten** — appBar, body, floatingActionButton, drawer, bottomNavigationBar, bottomSheet… and more

</details>

**8. Your page has no AppBar, and the text hides behind the clock. What fixes it?**

- A) Center
- B) SafeArea
- C) A bigger font
- D) A Drawer

<details><summary>Show the answer</summary>

**B) SafeArea** — SafeArea adds exactly the padding the device needs

</details>

## 3.5 Text & Icon

**9. How many Material icons does Flutter give you, free and ready to use?**

- A) About fifty
- B) A few hundred
- C) Thousands
- D) None — you download each one

<details><summary>Show the answer</summary>

**C) Thousands** — Thousands, each in several styles: filled, outlined, rounded, sharp

</details>

**10. Which property cuts long text and shows “…” at the end?**

- A) textAlign
- B) softWrap
- C) overflow: TextOverflow.ellipsis
- D) letterSpacing

<details><summary>Show the answer</summary>

**C) overflow: TextOverflow.ellipsis** — Together with maxLines, it cuts the text and adds three dots

</details>

## 3.6 Assets: images & fonts

**11. The file is there and the path is right. Why can't the app find the image?**

- A) PNG isn't supported
- B) The image is too big
- C) It isn't listed in pubspec.yaml
- D) It needs the internet

<details><summary>Show the answer</summary>

**C) It isn't listed in pubspec.yaml** — Flutter only packs files you list in pubspec.yaml

</details>

**12. You added a new folder of images to pubspec.yaml. What do you need to see them?**

- A) Nothing, hot reload is enough
- B) A hot restart
- C) Reinstall Flutter
- D) Restart the computer

<details><summary>Show the answer</summary>

**B) A hot restart** — New assets are packed on a hot restart

</details>

## 3.7 Container, decoration & spacing

**13. A Container with only a colour — no size, no child. What do you see?**

- A) Nothing: it's zero size
- B) A small square
- C) It fills all the space it can
- D) An error

<details><summary>Show the answer</summary>

**C) It fills all the space it can** — No child and no size → a Container grows as big as its parent allows

</details>

**14. Which property adds space OUTSIDE a Container's border?**

- A) padding
- B) margin
- C) alignment
- D) decoration

<details><summary>Show the answer</summary>

**B) margin** — margin = outside, padding = inside

</details>

## 3.8 Your first custom widget

**15. You need the same product card twenty times. What's the best plan?**

- A) Copy and paste it twenty times
- B) Write one widget class, use it twenty times
- C) Take a screenshot of it
- D) Flutter can't do that

<details><summary>Show the answer</summary>

**B) Write one widget class, use it twenty times** — One class, many uses — change it once, every card updates

</details>

**16. Which is the correct name for a widget class, and its file?**

- A) product_card in ProductCard.dart
- B) ProductCard in product_card.dart
- C) productCard in productcard.dart
- D) PRODUCT_CARD in card.dart

<details><summary>Show the answer</summary>

**B) ProductCard in product_card.dart** — Classes are UpperCamelCase, files are snake_case

</details>

## 3.9 Widget parameters & const

**17. What does the word const in front of a widget really do?**

- A) Makes the text bold
- B) Builds it once, and reuses the same object
- C) Makes the code faster to type
- D) Nothing at all

<details><summary>Show the answer</summary>

**B) Builds it once, and reuses the same object** — A const widget is created once, before the app runs, and reused

</details>

**18. Inside build, name comes from a parameter. Which line can be const?**

- A) Text(name)
- B) Text('Welcome!')
- C) Text(name.toUpperCase())
- D) None of them

<details><summary>Show the answer</summary>

**B) Text('Welcome!')** — Only values known while writing the code can be const

</details>

## 3.10 Buttons & taps

**19. A button's onPressed is null. What happens?**

- A) The app crashes
- B) The button disappears
- C) It turns grey and ignores taps
- D) Nothing, it works normally

<details><summary>Show the answer</summary>

**C) It turns grey and ignores taps** — A null callback means: disabled — no extra flag needed

</details>

**20. Which line correctly connects a button to a function called buy?**

- A) onPressed: buy()
- B) onPressed: buy
- C) onPressed: 'buy'
- D) onPressed = buy()

<details><summary>Show the answer</summary>

**B) onPressed: buy** — Hand the function over — the brackets would call it immediately

</details>

## 3.11 StatefulWidget & setState

**21. You tap + three times. The console prints 1, 2, 3. What number is on the screen?**

- A) 3
- B) 0
- C) 1
- D) The app crashes

<details><summary>Show the answer</summary>

**B) 0** — The variable changed — but nobody told Flutter to draw again

</details>

**22. Which line makes the screen show the new value?**

- A) count++;
- B) print(count);
- C) setState(() { count++; });
- D) build(context);

<details><summary>Show the answer</summary>

**C) setState(() { count++; });** — setState changes the data AND asks for a new frame

</details>

## 3.12 The widget lifecycle

**23. A widget with a running timer is removed from the screen. What happens to the timer?**

- A) It stops by itself
- B) It keeps running
- C) The app restarts
- D) It pauses until the widget returns

<details><summary>Show the answer</summary>

**B) It keeps running** — Flutter removes the widget — but your timer only stops if you cancel it

</details>

**24. Where should you start a timer that a widget needs?**

- A) In build()
- B) In initState()
- C) In dispose()
- D) In main()

<details><summary>Show the answer</summary>

**B) In initState()** — initState runs once — and dispose is where you stop it

</details>

**25. Which line belongs in dispose()?**

- A) timer = Timer.periodic(…)
- B) setState(() { seconds++; })
- C) timer?.cancel();
- D) super.initState();

<details><summary>Show the answer</summary>

**C) timer?.cancel();** — dispose() stops what initState() started

</details>

## 3.13 Dice Roller, part 1: layout & assets

**26. In Color(0xFF4A148C), what does the FF right after 0x mean?**

- A) The colour is red
- B) Fully opaque — not see-through
- C) Font size
- D) It's a typo

<details><summary>Show the answer</summary>

**B) Fully opaque — not see-through** — The first two hex digits are the alpha channel (opacity)

</details>

## 3.14 Dice Roller, part 2: rolling with state

**27. Quick recall: our dice must remember which side is up. Where does changing data live?**

- A) In a StatelessWidget field
- B) In a State object
- C) In main()
- D) In pubspec.yaml

<details><summary>Show the answer</summary>

**B) In a State object** — Changing data lives in State — and setState redraws

</details>

**28. What range does randomizer.nextInt(6) + 1 give?**

- A) 0 to 5
- B) 1 to 6
- C) 0 to 6
- D) 1 to 7

<details><summary>Show the answer</summary>

**B) 1 to 6** — nextInt(6) → 0…5, plus one → 1…6

</details>
