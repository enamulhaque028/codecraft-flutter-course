void main() {
  for (var input in ['29', 'abc']) {
    try {
      var age = int.parse(input);
      print('Next year: ${age + 1}');
    } catch (e) {
      print('Could not read "$input": $e');
    }
  }
  print('The program keeps running ✅');
}
