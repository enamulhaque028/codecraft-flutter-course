class Counter {
  static int total = 0;
  int mine = 0;

  void add() {
    total++;
    mine++;
  }
}

void main() {
  var a = Counter();
  var b = Counter();
  a.add();
  a.add();
  b.add();
  print('${Counter.total} ${a.mine} ${b.mine}');
}
