# Solution · 5.13 Try it yourself

**Task:** give each summary item a soft rounded background, like the answer buttons. Then add a little "Your answers" label above the list. And change the style in one place.

**The background:** in [`widgets/summary_item.dart`](lib/widgets/summary_item.dart), the `Row` gets wrapped in a `Container` with the same colour and radius as `AnswerButton`:

```dart
return Container(
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: Colors.white10,
    borderRadius: BorderRadius.circular(16),
  ),
  child: Row(
    ...
  ),
);
```

**One place:** this is the reason we made `SummaryItem` its own widget. The style lives inside it, so all six rows change together. Try `Colors.white12` or a radius of `24`, hot reload, and every item follows. There's nothing to change in `results_screen.dart`.

**The label:** in [`results_screen.dart`](lib/results_screen.dart), just above the `Expanded` list:

```dart
const Align(
  alignment: .centerLeft,
  child: Text(
    'Your answers',
    style: TextStyle(
      color: Colors.white70,
      fontWeight: .bold,
    ),
  ),
),
const SizedBox(height: 12),
```

The `Column` centres its children, so `Align` pushes the label back to the left edge, in line with the cards. With the rows now in boxes I also cut the gap between them from `16` to `12`.

Files: [`widgets/summary_item.dart`](lib/widgets/summary_item.dart) · [`results_screen.dart`](lib/results_screen.dart)
