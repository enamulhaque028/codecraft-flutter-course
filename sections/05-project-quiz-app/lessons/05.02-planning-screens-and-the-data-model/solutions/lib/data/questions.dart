import '../models/quiz_question.dart';

const questions = [
  QuizQuestion(
    'Which widget places its children side by side?',
    ['Row', 'Column', 'Stack', 'ListView'],
  ),
  QuizQuestion(
    'What does setState() do?',
    ['Rebuilds the widget', 'Saves data to disk', 'Restarts the app', 'Opens a new screen'],
  ),
  QuizQuestion(
    'What does hot reload keep?',
    ['The app\'s state', 'Nothing at all', 'Only the images', 'Only the theme'],
  ),
  QuizQuestion(
    'Which widget hands a child the leftover space?',
    ['Expanded', 'Padding', 'Center', 'SizedBox'],
  ),
  QuizQuestion(
    'A variable you set once, at runtime, is…',
    ['final', 'const', 'var', 'dynamic'],
  ),
  QuizQuestion(
    'Which list builds its items only when needed?',
    ['ListView.builder', 'Column', 'ListView', 'Wrap'],
  ),
  // ✍️ Try it yourself: two new questions — the right answer is always first.
  QuizQuestion(
    'Which widget lets you place one widget on top of another?',
    ['Stack', 'Row', 'Wrap', 'Padding'],
  ),
  QuizQuestion(
    'Where do you start a timer that a StatefulWidget needs?',
    ['initState()', 'build()', 'dispose()', 'main()'],
  ),
];
