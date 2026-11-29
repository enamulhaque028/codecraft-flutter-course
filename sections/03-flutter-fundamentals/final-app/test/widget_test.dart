import 'package:flutter_test/flutter_test.dart';

import 'package:dice_roller/main.dart' as app;

void main() {
  testWidgets('the app starts', (tester) async {
    app.main();
    await tester.pump();
  });
}
