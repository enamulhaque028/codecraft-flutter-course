void bookTable({required String name, int people = 2, String? note}) {
  var extra = note == null ? '' : ' ($note)';
  print('Table for $people, under $name$extra');
}

void main() {
  bookTable(name: 'Mia');
  bookTable(name: 'Omar', people: 6, note: 'birthday');
}
