void printLength(String? text) {
  if (text != null) {
    print('${text.length} letters');
  } else {
    print('Nothing to measure');
  }
}

void main() {
  printLength('Flutter');
  printLength(null);
}
