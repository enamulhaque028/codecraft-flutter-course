void main() {
  var stars = 4;
  var label = switch (stars) {
    5 => 'Amazing',
    4 || 3 => 'Good',
    _ => 'Meh',
  };
  print(label);
}
