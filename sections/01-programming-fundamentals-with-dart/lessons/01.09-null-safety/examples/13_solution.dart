void main() {
  var emails = <String, String?>{
    'Mia': 'MIA@Example.com',
    'Omar': null,
  };

  for (var entry in emails.entries) {
    var email = entry.value?.toLowerCase() ?? 'no email';
    print('${entry.key}: $email');
  }
}
