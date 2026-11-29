# Solution · 5.4 Try it yourself

**Task:** make the corner radius 24 on all four tiles, by hand, and count your edits.

**Answer: 8 edits.** Each tile has its radius twice: on the `Material` (the surface) and on the `InkWell` (so the ripple stays inside the corners). Four tiles × two places = eight.

See [`questions_screen.dart`](lib/questions_screen.dart): every `BorderRadius.circular(16)` is now `BorderRadius.circular(24)`.

Keep that number in mind: in lesson 5.5 the same change becomes **one** edit.
