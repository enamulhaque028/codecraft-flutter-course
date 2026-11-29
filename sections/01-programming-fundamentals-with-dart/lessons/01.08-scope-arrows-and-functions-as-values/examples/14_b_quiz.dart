void main() {
  var words = ['cat', 'giraffe', 'ox', 'zebra'];
  print(words.where((w) => w.length > 2).map((w) => w.length).toList());
}
