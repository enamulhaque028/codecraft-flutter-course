enum Planet {
  mercury(3.7),
  earth(9.8),
  mars(3.7),
  jupiter(24.8);

  const Planet(this.gravity);

  final double gravity;

  double weightOf(double earthKg) => earthKg * gravity / 9.8;
}

void main() {
  for (final planet in Planet.values) {
    final kg = planet.weightOf(70).toStringAsFixed(1);
    print('${planet.name.padRight(8)} $kg kg');
  }
}
