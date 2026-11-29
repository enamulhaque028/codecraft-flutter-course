/// Small helpers for our library app.
String shelfLabel(String title, String author) => '${_initials(author)} · $title';

String _initials(String name) =>
    name.split(' ').map((part) => part[0]).join();
