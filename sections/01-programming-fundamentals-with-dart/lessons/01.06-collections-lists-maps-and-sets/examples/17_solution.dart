void main() {
  var sentence = 'the cat and the dog and the bird';
  var counts = <String, int>{};

  for (var word in sentence.split(' ')) {
    counts[word] = (counts[word] ?? 0) + 1;
  }
  print(counts);
}
