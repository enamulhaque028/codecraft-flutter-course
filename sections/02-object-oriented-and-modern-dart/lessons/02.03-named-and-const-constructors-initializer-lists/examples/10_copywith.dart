class Profile {
  final String name;
  final String city;
  final int age;

  const Profile({required this.name, required this.city, required this.age});

  Profile copyWith({String? name, String? city, int? age}) {
    return Profile(
      name: name ?? this.name,
      city: city ?? this.city,
      age: age ?? this.age,
    );
  }

  @override
  String toString() => '$name, $age, from $city';
}

void main() {
  const mia = Profile(name: 'Mia', city: 'Dhaka', age: 29);
  final moved = mia.copyWith(city: 'London');
  final older = moved.copyWith(age: 30);

  print(mia);
  print(moved);
  print(older);
}
