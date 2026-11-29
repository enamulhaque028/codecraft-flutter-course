void main() {
  var mia = {'Dune', 'Cosmos', 'SPQR'};
  var omar = {'Cosmos', 'Foundation', 'Dune'};

  print(mia.intersection(omar));
  print(mia.union(omar));
  print(mia.difference(omar));
  print(['a', 'b', 'a', 'c', 'b'].toSet().length);
}
