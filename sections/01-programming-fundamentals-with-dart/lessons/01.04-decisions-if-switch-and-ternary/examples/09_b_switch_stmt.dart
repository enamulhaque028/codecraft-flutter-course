void main() {
  var day = 'Saturday';

  switch (day) {
    case 'Monday':
      print('Fresh start!');
    case 'Friday':
      print('Almost weekend!');
    case 'Saturday' || 'Sunday':
      print('Weekend!');
    default:
      print('A regular day.');
  }
}
