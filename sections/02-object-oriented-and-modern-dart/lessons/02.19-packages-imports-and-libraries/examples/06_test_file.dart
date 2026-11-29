import 'package:library_tools/library_tools.dart';
import 'package:test/test.dart';

void main() {
  test('shelfLabel', () {
    expect(shelfLabel('Dune', 'Frank Herbert'), 'FH · Dune');
  });
}
