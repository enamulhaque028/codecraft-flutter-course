# Solutions · 5.5 Try it yourself

| Task | Where |
|---|---|
| One change → four tiles | In [`answer_button.dart`](lib/widgets/answer_button.dart), `color: Colors.white10` → `Colors.indigo.shade400`. **One** edit, and all four tiles follow. |
| Extract a `ProgressHeader` widget | [`widgets/progress_header.dart`](lib/widgets/progress_header.dart): the counter text and the progress bar, moved out of the questions screen. |
| Params: `current` + `total` | `ProgressHeader(current: 1, total: 6)`. The text and the bar's value are both computed from these two numbers. |

The questions screen now reads like a table of contents: a `ProgressHeader`, the question, and four `AnswerButton`s.
