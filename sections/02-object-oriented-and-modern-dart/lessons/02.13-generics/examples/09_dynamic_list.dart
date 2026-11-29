void main() {
  var mystery = [];
  var names = <String>[];
  var inferred = ['Mia', 'Omar'];

  print(mystery.runtimeType);
  print(names.runtimeType);
  print(inferred.runtimeType);
  print(inferred is List<int>);
}
