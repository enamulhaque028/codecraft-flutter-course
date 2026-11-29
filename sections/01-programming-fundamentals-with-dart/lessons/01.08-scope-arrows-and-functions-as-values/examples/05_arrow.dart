int square(int x) => x * x;

bool isAdult(int age) => age >= 18;

String shout(String text) => '${text.toUpperCase()}!';

void main() {
  print(square(7));
  print(isAdult(16));
  print(shout('hello'));
}
