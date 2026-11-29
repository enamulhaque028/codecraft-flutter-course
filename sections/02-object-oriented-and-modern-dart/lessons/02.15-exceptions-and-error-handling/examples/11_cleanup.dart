void readFile(String name) {
  print('📂 open $name');
  try {
    if (name.endsWith('.png')) throw FormatException('Not a text file');
    print('📄 reading $name');
  } finally {
    print('🔒 close $name');
  }
}

void main() {
  readFile('notes.txt');
  try {
    readFile('photo.png');
  } on FormatException catch (e) {
    print('❌ ${e.message}');
  }
}
