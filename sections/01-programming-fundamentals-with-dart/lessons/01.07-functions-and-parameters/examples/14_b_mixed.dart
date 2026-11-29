void sendMessage(String to, String text, {bool urgent = false}) {
  var prefix = urgent ? '🚨 ' : '';
  print('$prefix$to: $text');
}

void main() {
  sendMessage('Mia', 'Lunch at noon?');
  sendMessage('Omar', 'The server is down!', urgent: true);
}
