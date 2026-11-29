# Section 4 quiz · Layouts

Every question from the videos. Answer first, then open the box to check.

## 4.1 Constraints go down, sizes go up

**1. A Container with width: 100 and height: 100 is the app's home. How big is it on screen?**

- A) 100 × 100, top left
- B) 100 × 100, in the middle
- C) The whole screen
- D) Nothing shows

<details><summary>Show the answer</summary>

**C) The whole screen** — The screen forces its child to be exactly screen-sized

</details>

**2. Center → Container(width: 1000). The phone is 402 wide. How wide is the box?**

- A) 1000
- B) 402
- C) 100
- D) 0

<details><summary>Show the answer</summary>

**B) 402** — The child asks for 1000; Center allows at most 402

</details>

## 4.2 Row & Column

**3. Two widgets side by side, like an icon next to a number: which widget do you reach for?**

- A) Column
- B) Row
- C) Stack
- D) Center

<details><summary>Show the answer</summary>

**B) Row** — Row = left to right, Column = top to bottom

</details>

**4. Yellow and black stripes appear on the right side of a Row. What happened?**

- A) The app crashed
- B) The children need more width than the Row has
- C) An image failed to load
- D) Hot reload failed

<details><summary>Show the answer</summary>

**B) The children need more width than the Row has** — Overflow: the children's natural widths add up to more than the screen

</details>

## 4.3 Alignment on both axes

**5. You wrap a Column of three boxes in a Center. Where do the boxes end up?**

- A) Dead centre of the screen
- B) Centred left to right, but at the top
- C) Top left
- D) Bottom centre

<details><summary>Show the answer</summary>

**B) Centred left to right, but at the top** — A Column is as tall as it's allowed to be — so there's nothing to centre vertically

</details>

**6. A Column's children are 80 px wide. You set crossAxisAlignment: .end. Why might nothing move?**

- A) end only works in Rows
- B) The Column is only as wide as its widest child
- C) You need a hot restart
- D) end means bottom

<details><summary>Show the answer</summary>

**B) The Column is only as wide as its widest child** — No spare width → nothing to align. Add a wider child or stretch the Column

</details>

## 4.4 Expanded, Flexible & Spacer

**7. A Row holds an avatar, a long message and the time. The message is too long. What fixes it best?**

- A) Make the font tiny
- B) Wrap the message in Expanded
- C) Delete the time
- D) Use a Column instead

<details><summary>Show the answer</summary>

**B) Wrap the message in Expanded** — Expanded gives the message exactly the space that's left

</details>

**8. Three Expanded children have flex 1, 1 and 2. What share does the last one get?**

- A) One third
- B) Half
- C) A quarter
- D) All of it

<details><summary>Show the answer</summary>

**B) Half** — 1 + 1 + 2 = 4 shares → the last gets 2 of 4 = half

</details>

## 4.5 Stack & Positioned

**9. In a Stack, which child is drawn on top?**

- A) The first child
- B) The last child
- C) The biggest child
- D) The one with the highest z-index

<details><summary>Show the answer</summary>

**B) The last child** — A Stack paints its children in order — later ones cover earlier ones

</details>

**10. A Positioned child has left: 0 and right: 0, and no width. How wide is it?**

- A) 0 pixels
- B) Its natural width
- C) As wide as the Stack
- D) It throws an error

<details><summary>Show the answer</summary>

**C) As wide as the Stack** — Left and right together stretch it from edge to edge

</details>

## 4.6 Spacing & alignment helpers

**11. You want a picture that's always twice as wide as it is tall, on every screen size. Which widget?**

- A) SizedBox
- B) AspectRatio
- C) Padding
- D) Center

<details><summary>Show the answer</summary>

**B) AspectRatio** — AspectRatio sets the height from the width — on any screen

</details>

**12. Alignment(-1, 1): where does the child go?**

- A) Top left
- B) Top right
- C) Bottom left
- D) Bottom right

<details><summary>Show the answer</summary>

**C) Bottom left** — x = −1 → left edge, y = +1 → bottom edge

</details>

## 4.7 ListView & ListView.builder

**13. A shop has 1,000 products. With ListView.builder, how many item widgets does Flutter create when the screen opens?**

- A) All 1,000
- B) About as many as fit on screen
- C) Just one
- D) None until you scroll

<details><summary>Show the answer</summary>

**B) About as many as fit on screen** — builder creates items lazily — only what's on (or near) the screen

</details>

**14. Your ListView.builder has itemCount: 50. What values can index have?**

- A) 1 to 50
- B) 0 to 49
- C) 0 to 50
- D) Any number

<details><summary>Show the answer</summary>

**B) 0 to 49** — Indexes start at zero, so the last one is itemCount − 1

</details>

## 4.8 GridView

**15. A gallery uses maxCrossAxisExtent: 150. The phone is 402 points wide. How many columns?**

- A) 2
- B) 3
- C) 4
- D) 150

<details><summary>Show the answer</summary>

**B) 3** — Flutter fits as few columns as it can, with none wider than 150 → 3

</details>

**16. childAspectRatio: 2. What shape are the tiles?**

- A) Twice as tall as wide
- B) Twice as wide as tall
- C) Square
- D) Two tiles per row

<details><summary>Show the answer</summary>

**B) Twice as wide as tall** — ratio = width ÷ height → 2 means width is double the height

</details>

## 4.9 Scrolling & fixing overflow

**17. Which of these widgets scrolls on its own?**

- A) Column
- B) Container
- C) SingleChildScrollView
- D) Padding

<details><summary>Show the answer</summary>

**C) SingleChildScrollView** — Column and Container never scroll — you add scrolling by wrapping

</details>

**18. A Column holds a heading and a ListView.builder. The console says 'unbounded height'. What's the fix?**

- A) Wrap the ListView in Expanded
- B) Wrap the Column in Center
- C) Add more items
- D) Use a Row instead

<details><summary>Show the answer</summary>

**A) Wrap the ListView in Expanded** — Expanded gives the list a real limit: the height that's left

</details>

## 4.10 Material building blocks: Card, ListTile, Chip

**19. How many widgets does it take to build one contact row: avatar, name, job title, arrow, and a tap ripple?**

- A) One
- B) Three
- C) Five
- D) Ten

<details><summary>Show the answer</summary>

**A) One** — ListTile: leading, title, subtitle, trailing and onTap in one widget

</details>

**20. Six chips don't fit in a Row. Which widget lets them flow onto a second line?**

- A) Expanded
- B) Wrap
- C) Stack
- D) Flexible

<details><summary>Show the answer</summary>

**B) Wrap** — Wrap breaks onto new lines, like words in a paragraph

</details>

## 4.11 Profile Card UI, part 1: from design to layout

**21. Before you write any code for a new screen, what's the most useful first step?**

- A) Pick the colours
- B) Draw boxes around the design and name the widgets
- C) Write the whole file at once
- D) Search for a package

<details><summary>Show the answer</summary>

**B) Draw boxes around the design and name the widgets** — Boxes → widgets → tree. Then code, one box at a time

</details>

**22. The avatar hangs 50 px below the Stack. Why do we still need SizedBox(height: 60) underneath?**

- A) To make the avatar bigger
- B) A Stack's size ignores its Positioned children
- C) SizedBox centres the name
- D) Clip.none needs it

<details><summary>Show the answer</summary>

**B) A Stack's size ignores its Positioned children** — Positioned overhang takes no space in the Column — we reserve it ourselves

</details>

## 4.12 Profile Card UI, part 2: details & polish

**23. Quick recall from part one: why did we put a SizedBox(height: 60) under the Stack?**

- A) For the buttons
- B) The avatar's overhang takes no space
- C) To centre the name
- D) It's required by Scaffold

<details><summary>Show the answer</summary>

**B) The avatar's overhang takes no space** — Positioned children don't count towards the Stack's size

</details>

**24. The profile gets taller than the screen. It's one long page, not a list of similar items. What do you wrap the Column in?**

- A) ListView.builder
- B) SingleChildScrollView
- C) Expanded
- D) Stack

<details><summary>Show the answer</summary>

**B) SingleChildScrollView** — One long page → SingleChildScrollView. Many similar items → ListView.builder

</details>
