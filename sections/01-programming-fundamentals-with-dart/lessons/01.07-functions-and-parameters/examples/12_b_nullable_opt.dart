String label(String product, {String? note}) {
  if (note == null) {
    return product;
  }
  return '$product ($note)';
}

void main() {
  print(label('Coffee'));
  print(label('Coffee', note: 'oat milk'));
}
