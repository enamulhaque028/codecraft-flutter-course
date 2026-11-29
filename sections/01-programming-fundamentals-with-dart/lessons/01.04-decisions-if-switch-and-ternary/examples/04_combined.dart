void main() {
  var isWeekend = true;
  var temperature = 26;

  if (isWeekend && temperature > 22) {
    print('Beach day!');
  } else if (isWeekend) {
    print('Movie day.');
  } else {
    print('Work day.');
  }
}
