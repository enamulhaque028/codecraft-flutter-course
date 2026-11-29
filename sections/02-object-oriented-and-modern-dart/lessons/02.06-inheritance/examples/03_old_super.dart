// Super parameters (modern Dart, what we used):
Book(super.title, super.year, this.author);

// The same thing, the classic way you'll see in older code:
Book(String title, int year, this.author) : super(title, year);
