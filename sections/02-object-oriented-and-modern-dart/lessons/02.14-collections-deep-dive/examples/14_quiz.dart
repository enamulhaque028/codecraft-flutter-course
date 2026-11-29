void main() {
  var nums = [1, 2, 3, 4];
  var result = nums.where((n) => n.isEven).map((n) => n * 10).toList();
  print(result);
}
