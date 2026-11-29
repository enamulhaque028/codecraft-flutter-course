void main() {
  var age = 20;
  var hasTicket = false;

  if (age >= 18) {
    if (hasTicket) {
      print('Enjoy the show!');
    } else {
      print('Please buy a ticket first.');
    }
  } else {
    print('Sorry, adults only.');
  }
}
